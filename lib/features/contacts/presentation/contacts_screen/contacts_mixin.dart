import 'package:contacts/enums/contact_page_states.dart';
import 'package:contacts/features/contacts/cubit/contacts_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

mixin ContactsMixin<T extends StatefulWidget> on State<T> {
  late final FocusNode focusNode;
  final ValueNotifier<bool> isSearchStateActiveNotifier = ValueNotifier(false);
  late final ValueNotifier<String> searchKeyNotifier;
  final TextEditingController searchController = TextEditingController();

  void changeSearchKey(String newSearchKey) {
    searchKeyNotifier.value = newSearchKey;
  }

  void clearInputs() {
    searchKeyNotifier.value = "";
    searchController.value = TextEditingValue.empty;
  }

  void onPopInvoke() {
    clearInputs();
    focusNode.unfocus();
  }

  @override
  void initState() {
    final contactsCubit = context.read<ContactsCubit>();
    super.initState();
    searchKeyNotifier = ValueNotifier("")
      ..addListener(() {
        if (searchKeyNotifier.value != searchController.text) {
          searchController.value = TextEditingValue(
            text: searchKeyNotifier.value,
          );
        }
      });
    focusNode = FocusNode()
      ..addListener(() {
        if (focusNode.hasFocus) {
          isSearchStateActiveNotifier.value = true;
          contactsCubit.changeLoadedPageState(
            ContactPageStates.contactSearching,
          );
        } else {
          isSearchStateActiveNotifier.value = false;
          contactsCubit.changeLoadedPageState(ContactPageStates.contacts);
        }
      });
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }
}
