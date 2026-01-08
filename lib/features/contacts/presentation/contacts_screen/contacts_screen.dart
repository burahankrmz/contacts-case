import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/enums/contact_page_states.dart';
import 'package:contacts/features/contacts/cubit/contacts_cubit.dart';
import 'package:contacts/features/contacts/presentation/contacts_screen/widgets/empty_contacts_view.dart';
import 'package:contacts/features/contacts/presentation/contacts_screen/widgets/filled_contacts_view.dart';
import 'package:contacts/features/contacts/presentation/create_contact_screen/widgets/success_screen.dart';
import 'package:contacts/features/contacts/presentation/contacts_screen/contacts_mixin.dart';
import 'package:contacts/features/contacts/presentation/search_contact_screen/search_contacts_screen.dart';
import 'package:contacts/features/contacts/presentation/search_contact_screen/widgets/contact_search_field.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:contacts/utils/helpers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen>
    with ContactsMixin<ContactsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          final state = context.read<ContactsCubit>().state;
          if (state is ContactsLoaded &&
              state.pageState == ContactPageStates.contacts) {
            FocusScope.of(context).unfocus();
          }
        },
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 39.h),
            child: Column(
              children: [
                BlocBuilder<ContactsCubit, ContactsState>(
                  buildWhen: (previous, current) {
                    if (previous is ContactsLoaded &&
                        current is ContactsLoaded) {
                      if (current.pageState == ContactPageStates.contactAdded ||
                          previous.pageState ==
                              ContactPageStates.contactAdded) {
                        return true;
                      } else {
                        return false;
                      }
                    } else {
                      return false;
                    }
                  },
                  builder: (context, state) {
                    if (state is ContactsLoaded &&
                        state.pageState == ContactPageStates.contactAdded) {
                      return SizedBox.shrink();
                    } else {
                      return _contactsHeader(context);
                    }
                  },
                ),
                BlocBuilder<ContactsCubit, ContactsState>(
                  buildWhen: (previous, current) {
                    if (previous is ContactsLoaded &&
                        current is ContactsLoaded) {
                      if (previous.pageState != current.pageState || previous.contacts != current.contacts) {
                        return true;
                      } else {
                        return false;
                      }
                    } else {
                      return true;
                    }
                  },
                  builder: (context, state) {
                    if (state is ContactsLoaded) {
                      if (state.pageState == ContactPageStates.contacts) {
                        if (state.contacts.isEmpty) {
                          return EmptyContactsView();
                        } else {
                          return FilledContactsView();
                        }
                      } else if (state.pageState ==
                          ContactPageStates.contactAdded) {
                        return ContactCreationSuccessScreen();
                      } else if (state.pageState ==
                          ContactPageStates.contactSearching) {
                        return SearchContactsScreen(
                          onPop: () => onPopInvoke(),
                          searchKeyNotifier: searchKeyNotifier,
                        );
                      } else {
                        return SizedBox();
                      }
                    } else {
                      return SizedBox.shrink();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Column _contactsHeader(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Contacts", style: AppTextTheme.headLineExtraBold),
            IconButton(
              onPressed: () => showCreateContactModalBottomSheet(context),
              icon: Icon(
                CupertinoIcons.add_circled_solid,
                color: ColorPalette.primaryBlue,
                size: 24.w,
              ),
            ),
          ],
        ),
        SizedBox(height: 26.h),
        ValueListenableBuilder(
          valueListenable: isSearchStateActiveNotifier,
          builder: (context, isSearching, child) {
            return ContactSearchField(
              iconColor: isSearching
                  ? ColorPalette.gray900
                  : ColorPalette.gray300,
              focusNode: focusNode,
              controller: searchController,
              onChange: changeSearchKey,
            );
          },
        ),
      ],
    );
  }
}
