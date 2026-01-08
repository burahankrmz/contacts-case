import 'package:bloc/bloc.dart';
import 'package:contacts/enums/contact_page_states.dart';
import 'package:contacts/features/contacts/cubit/contacts_cubit.dart';
import 'package:contacts/features/contacts/domain/contact_user.dart';
import 'package:contacts/utils/result.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'contact_profile_state.dart';

class ContactProfileCubit extends Cubit<ContactProfileState> {
  final ContactsCubit contactsCubit;
  final ContactUser contactUser;
  ContactProfileCubit({required this.contactsCubit, required this.contactUser})
    : super(
        ContactProfileState(
          contactUser: contactUser,
          pageState: ContactPageStates.contactProfile,
        ),
      );

  Future<void> saveUserToPhone(
    VoidCallback onSuccess,
    ContactUser savingUser,
  ) async {
    final saveResult = await contactsCubit.saveContactToPhone(savingUser);
    switch (saveResult) {
      case Success(:final value):
        emit(state.copyWith(contactUser: value));
        onSuccess;
      case Failure(:final exception):
        debugPrint(exception.toString());
    }
  }

  void changePageState(ContactPageStates newPageState) =>
      emit(state.copyWith(pageState: newPageState));
}
