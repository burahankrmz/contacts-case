import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/features/contacts/cubit/contacts_cubit.dart';
import 'package:contacts/features/contacts/presentation/contacts_screen/widgets/contact_user_card.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:contacts/utils/helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FilledContactsView extends StatelessWidget {
  const FilledContactsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContactsCubit, ContactsState>(
      buildWhen: (previous, current) {
        if ((previous as ContactsLoaded).contacts !=
            (current as ContactsLoaded).contacts) {
          return true;
        } else {
          return false;
        }
      },
      builder: (context, state) {
        final uniqueCharacters = Set.from(
          (state as ContactsLoaded).contacts
              .map((contact) => contact.firstCharacter)
              .toList(),
        ).toList();
        final contacts = state.contacts;
        return Expanded(
          child: ListView.separated(
            separatorBuilder: (context, index) {
              return SizedBox(height: 24.h);
            },
            padding: EdgeInsets.symmetric(vertical: 16.h),
            itemCount: uniqueCharacters.length,
            itemBuilder: (context, index) {
              final currentCharacter = uniqueCharacters[index];
              final currentCharacterContactList = contacts
                  .where(
                    (contact) => contact.firstCharacter == currentCharacter,
                  )
                  .toList();
              return IntrinsicHeight(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsetsGeometry.symmetric(
                          vertical: 7.h,
                          horizontal: 10.w,
                        ),
                        child: Text(
                          currentCharacter,
                          style: AppTextTheme.titleMediumSemiBold.copyWith(
                            color: ColorPalette.gray300,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: Divider(color: ColorPalette.gray50),
                      ),
                      Column(
                        children: [
                          ...currentCharacterContactList.map(
                            (contact) => Column(
                              children: [
                                ContactUserCard(
                                  user: contact,
                                  onUserDeletion: () => showDeleteContactBottomSheet(contact),
                                  onUserEdit: () => showContactProfileBottomSheet(contact, true),
                                ),
                                Visibility(
                                  visible:
                                      currentCharacterContactList.last !=
                                      contact,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8.w,
                                    ),
                                    child: Divider(color: ColorPalette.gray50),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
