import 'package:contacts/constants/assets.dart';
import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/di/injector.dart';
import 'package:contacts/features/contacts/cubit/contacts_cubit.dart';
import 'package:contacts/features/contacts/data/contacts_cache_service.dart';
import 'package:contacts/features/contacts/domain/contact_user.dart';
import 'package:contacts/features/contacts/presentation/contacts_screen/widgets/contact_user_card.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:contacts/utils/helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

class SearchContactsScreen extends StatelessWidget {
  final Function() onPop;
  final ValueNotifier<String> searchKeyNotifier;
  const SearchContactsScreen({
    super.key,
    required this.onPop,
    required this.searchKeyNotifier,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (result, didPop) => onPop(),
      child: Column(
        children: [
          ValueListenableBuilder<String>(
            valueListenable: searchKeyNotifier,
            builder: (context, searchKey, child) {
              return Visibility(
                visible: searchKey.isEmpty,
                child: _buildSearchHistory(),
              );
            },
          ),
          ValueListenableBuilder<String>(
            valueListenable: searchKeyNotifier,
            builder: (context, searchKey, child) {
              return Visibility(
                visible: searchKey.isNotEmpty,
                child: _buildSearchContact(searchKey),
              );
            },
          ),
        ],
      ),
    );
  }

  Padding _buildSearchHistory() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "SEARCH HISTORY",
                style: AppTextTheme.titleMediumSemiBold.copyWith(
                  color: ColorPalette.gray300,
                ),
              ),
              TextButton(
                onPressed: () {
                  getIt<ContactsCacheRepository>().deleteAllSearchKeys();
                },
                child: Text(
                  "Clear All",
                  style: AppTextTheme.bodyRegular.copyWith(
                    color: ColorPalette.primaryBlue,
                    decoration: TextDecoration.underline,
                    decorationColor: ColorPalette.primaryBlue,
                  ),
                ),
              ),
            ],
          ),
          FutureBuilder<Box<String>>(
            future: getIt<ContactsCacheRepository>().searchKeyBox,
            builder: (context, asyncSnapshot) {
              if (!asyncSnapshot.hasData) return const SizedBox.shrink();
              final box = asyncSnapshot.data!;
              return ValueListenableBuilder(
                valueListenable: box.listenable(),
                builder: (context, _, _) {
                  final searchKeys = box.values.toList();
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Column(
                      children: [
                        ...searchKeys.map((searchKey) {
                          return Column(
                            children: [
                              Material(
                                color: Colors.white,
                                child: InkWell(
                                  onTap: () {
                                    searchKeyNotifier.value = searchKey;
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 12.h,
                                      horizontal: 12.w,
                                    ),
                                    child: Row(
                                      children: [
                                        Material(
                                          color: Colors.white,
                                          child: InkWell(
                                            onTap: () {
                                              getIt<ContactsCacheRepository>()
                                                  .deleteSearchKey(searchKey);
                                            },
                                            child: SvgPicture.asset(
                                              Assets.clearIcon,
                                              width: 16.w,
                                              height: 16.w,
                                              colorFilter: ColorFilter.mode(
                                                ColorPalette.gray950,
                                                BlendMode.srcIn,
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 8.w),
                                        Text(
                                          searchKey,
                                          style: AppTextTheme.titleMediumRegular
                                              .copyWith(
                                                color: Color(0xff4F4F4F),
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible: searchKeys.last != searchKey,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8.w,
                                  ),
                                  child: Divider(color: ColorPalette.gray50),
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchContact(String searchKey) {
    return BlocBuilder<ContactsCubit, ContactsState>(
      buildWhen: (prev, curr) {
        if (prev is ContactsLoaded && curr is ContactsLoaded) {
          if (prev.contacts != curr.contacts) {
            return true;
          }
          return false;
        }
        return false;
      },
      builder: (context, state) {
        if (state is ContactsLoaded) {
          final currentContacts = state.contacts;
          final filteredContacts = searchContacts(
            contacts: currentContacts,
            searchKey: searchKey,
          );
          if (filteredContacts.isNotEmpty) {
            return _buildFoundedContacts(filteredContacts);
          } else {
            return _buildNonFoundedContacts();
          }
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildNonFoundedContacts() {
    return Column(
      children: [
        SizedBox(height: 48.h),
        SvgPicture.asset(Assets.nonFoundContacts, width: 96.w, height: 96.w),
        SizedBox(height: 8.h),
        Text("No Results", style: AppTextTheme.headLineBold),
        SizedBox(height: 4.h),
        Text(
          "The user you are looking for could not be\nfound.",
          style: AppTextTheme.titleLargeMedium.copyWith(
            color: ColorPalette.gray900,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Padding _buildFoundedContacts(List<ContactUser> filteredContacts) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
              child: Text(
                "TOP NAME MATCHES",
                style: AppTextTheme.titleMediumSemiBold.copyWith(
                  color: ColorPalette.gray300,
                ),
              ),
            ),
            ...filteredContacts.map((contact) {
              return Column(
                children: [
                  ContactUserCard(
                    user: contact,
                    onUserDeletion: () => showDeleteContactBottomSheet(contact),
                    onUserEdit: () => showContactProfileBottomSheet(contact, true),
                    searchPageTap: () {
                      getIt<ContactsCacheRepository>().saveSearchKey(
                        searchKeyNotifier.value,
                      );
                    },
                  ),
                  Visibility(
                    visible: filteredContacts.last != contact,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Divider(color: ColorPalette.gray50),
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
