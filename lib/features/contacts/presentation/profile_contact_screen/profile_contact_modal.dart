import 'dart:typed_data';

import 'package:contacts/constants/assets.dart';
import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/enums/contact_page_states.dart';
import 'package:contacts/features/contacts/cubit/contacts_cubit.dart';
import 'package:contacts/features/contacts/domain/contact_user.dart';
import 'package:contacts/features/contacts/presentation/create_contact_screen/widgets/create_contact_textfield.dart';
import 'package:contacts/features/contacts/presentation/create_contact_screen/widgets/color_shadowed_image_avatar.dart';
import 'package:contacts/features/contacts/presentation/create_contact_screen/widgets/place_holder_avatar.dart';
import 'package:contacts/features/contacts/presentation/profile_contact_screen/widgets/only_read_textfield.dart';
import 'package:contacts/features/contacts/presentation/profile_contact_screen/cubit/contact_profile_cubit.dart';
import 'package:contacts/features/contacts/presentation/profile_contact_screen/profile_contact_modal_mixin.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:contacts/utils/helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileContactModal extends StatefulWidget {
  final ContactUser contactUser;
  final bool initialEditModeEnabled;
  const ProfileContactModal({
    super.key,
    required this.contactUser,
    this.initialEditModeEnabled = false,
  });

  @override
  State<ProfileContactModal> createState() => _ProfileContactModalState();
}

class _ProfileContactModalState extends State<ProfileContactModal>
    with ProfileContactModalMixin {
  @override
  Widget build(BuildContext context) {
    final contactsCubit = context.read<ContactsCubit>();
    return BlocProvider<ContactProfileCubit>(
      lazy: false,
      create: (_) {
        contactProfileCubit =
            ContactProfileCubit(
              contactsCubit: contactsCubit,
              contactUser: widget.contactUser,
            )..changePageState(
              widget.initialEditModeEnabled
                  ? ContactPageStates.contactEditing
                  : ContactPageStates.contactProfile,
            );
        return contactProfileCubit;
      },
      child: BlocBuilder<ContactProfileCubit, ContactProfileState>(
        buildWhen: (prev, curr) => prev.pageState != curr.pageState,
        builder: (context, state) {
          if (state.pageState == ContactPageStates.contactProfile) {
            return _buildProfileBody(state.contactUser);
          } else {
            return _buildEditBody(state.contactUser);
          }
        },
      ),
    );
  }

  Widget _buildEditBody(ContactUser choosenUser) {
    return Padding(
      padding: EdgeInsetsGeometry.only(left: 16.w, right: 16.w, top: 30.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () => cancelBtnHandler(),
                child: Text(
                  "Cancel",
                  style: AppTextTheme.titleLargeMedium.copyWith(
                    color: ColorPalette.primaryBlue,
                  ),
                ),
              ),
              Text(
                "Edit Contact",
                style: GoogleFonts.mulish().copyWith(
                  fontSize: 20.sp,
                  color: ColorPalette.gray950,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () => doneBtnHandler(choosenUser),
                child: Text(
                  "Done",
                  style: AppTextTheme.titleLargeBold.copyWith(
                    color: ColorPalette.primaryBlue,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 49.h),
          _buildUserAvatar(choosenUser),
          SizedBox(height: 32.h),
          CreateContactTextfield(
            hintText: 'First Name',
            controller: firstNameController,
            onInputTextCheckInfo: checkUserInfoFilled,
          ),
          SizedBox(height: 8.h),
          CreateContactTextfield(
            hintText: 'Last Name',
            controller: lastNameController,
            onInputTextCheckInfo: checkUserInfoFilled,
          ),
          SizedBox(height: 8.h),
          CreateContactTextfield(
            hintText: 'Phone Number',
            controller: phoneNumberController,
            onInputTextCheckInfo: checkUserInfoFilled,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileBody(ContactUser choosenUser) {
    return Padding(
      padding: EdgeInsetsGeometry.only(left: 16.w, right: 16.w, top: 30.h),
      child: Column(
        children: [
          Align(
            alignment: AlignmentGeometry.centerRight,
            child: PopupMenuButton(
              menuPadding: EdgeInsets.zero,
              position: PopupMenuPosition.under,
              color: Colors.white,
              constraints: BoxConstraints(minWidth: 165.w),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(12.r),
              ),
              itemBuilder: (context) {
                return [
                  PopupMenuItem(
                    onTap: () => editBtnHandler(),
                    padding: EdgeInsets.symmetric(
                      vertical: 8.h,
                      horizontal: 12.w,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Edit",
                          style: AppTextTheme.titleMediumMedium.copyWith(
                            color: ColorPalette.gray900,
                          ),
                        ),
                        SvgPicture.asset(
                          Assets.editContact,
                          colorFilter: ColorFilter.mode(
                            ColorPalette.gray950,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    enabled: false,
                    padding: EdgeInsets.zero,
                    height: 1.h,
                    child: Divider(
                      height: 1.h,
                      thickness: 1.h,
                      color: ColorPalette.gray200,
                    ),
                  ),
                  PopupMenuItem(
                    onTap: () => deleteBtnHandler(choosenUser),
                    padding: EdgeInsets.symmetric(
                      vertical: 8.h,
                      horizontal: 12.w,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Delete",
                            style: AppTextTheme.titleMediumMedium.copyWith(
                              color: ColorPalette.redDelete,
                            ),
                          ),
                          SvgPicture.asset(
                            Assets.deleteContact,
                            colorFilter: ColorFilter.mode(
                              ColorPalette.redDelete,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ];
              },
            ),
          ),
          SizedBox(height: 49.h),
          _buildUserAvatar(choosenUser),
          SizedBox(height: 8.h),
          TextButton(
            onPressed: () => choosePhotoBtnHandler(context),
            child: Text(
              "Change Photo",
              style: AppTextTheme.titleLargeBold.copyWith(
                color: ColorPalette.primaryBlue,
              ),
            ),
          ),
          SizedBox(height: 32.h),
          OnlyReadTextfield(fieldValue: choosenUser.firstName),
          SizedBox(height: 8.h),
          OnlyReadTextfield(fieldValue: choosenUser.lastName),
          SizedBox(height: 8.h),
          OnlyReadTextfield(fieldValue: choosenUser.phoneNumber),
          SizedBox(height: 47.h),
          BlocBuilder<ContactProfileCubit, ContactProfileState>(
            buildWhen: (prev, curr) =>
                prev.contactUser.isSavedDevice !=
                curr.contactUser.isSavedDevice,
            builder: (context, state) {
              return _SaveContactToPhoneBtn(
                enabled: !state.contactUser.isSavedDevice,
                enabledColor: ColorPalette.gray950,
                disabledColor: ColorPalette.gray100,
                onPress: state.contactUser.isSavedDevice
                    ? null
                    : () {
                        final successSnackbar = showSuccessSnackBarOnModalSheet(
                          "User is added to your phone!",
                          context,
                        );
                        context.read<ContactProfileCubit>().saveUserToPhone(
                          () => successSnackbar,
                          state.contactUser,
                        );
                      },
              );
            },
          ),
          SizedBox(height: 8.h),
          BlocBuilder<ContactProfileCubit, ContactProfileState>(
            buildWhen: (prev, curr) =>
                prev.contactUser.isSavedDevice !=
                curr.contactUser.isSavedDevice,
            builder: (context, state) {
              return Visibility(
                visible: state.contactUser.isSavedDevice,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 24.r,
                      color: ColorPalette.gray500,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      "This contact is already saved your phone.",
                      style: AppTextTheme.bodyMedium.copyWith(
                        color: ColorPalette.gray500,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  BlocBuilder<ContactProfileCubit, ContactProfileState> _buildUserAvatar(
    ContactUser choosenUser,
  ) {
    return BlocBuilder<ContactProfileCubit, ContactProfileState>(
      buildWhen: (prev, curr) =>
          prev.contactUser.profileImageUrl != curr.contactUser.profileImageUrl,
      builder: (context, state) {
        return ValueListenableBuilder<Uint8List?>(
          valueListenable: imageBytesNotifier,
          builder: (context, imageBytes, child) {
            if (imageBytes != null) {
              return ColorShadowedImageAvatar(localeImageBytes: imageBytes);
            } else {
              if (state.contactUser.profileImageUrl.isEmpty) {
                return PlaceHolderAvatar();
              } else {
                return ColorShadowedImageAvatar(
                  imageUrl: choosenUser.profileImageUrl,
                );
              }
            }
          },
        );
      },
    );
  }
}

class _SaveContactToPhoneBtn extends StatelessWidget {
  final bool enabled;
  final Color enabledColor;
  final Color disabledColor;
  final VoidCallback? onPress;
  const _SaveContactToPhoneBtn({
    required this.enabled,
    required this.enabledColor,
    required this.disabledColor,
    this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(64.r),
      child: InkWell(
        onTap: onPress,
        borderRadius: BorderRadius.circular(64.r),
        child: Container(
          width: double.maxFinite,
          decoration: BoxDecoration(
            border: Border.all(color: enabled ? enabledColor : disabledColor),
            borderRadius: BorderRadius.circular(64.r),
          ),
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 18.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.bookmark_border,
                    color: enabled ? enabledColor : disabledColor,
                    size: 23.w,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    "Save to My Phone Contact",
                    style: AppTextTheme.titleLargeSemiBold.copyWith(
                      color: enabled ? enabledColor : disabledColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
