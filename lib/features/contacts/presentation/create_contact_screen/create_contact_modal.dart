import 'dart:typed_data';

import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/features/contacts/presentation/create_contact_screen/create_contact_modal_mixin.dart';
import 'package:contacts/features/contacts/presentation/create_contact_screen/widgets/color_shadowed_image_avatar.dart';
import 'package:contacts/features/contacts/presentation/create_contact_screen/widgets/create_contact_textfield.dart';
import 'package:contacts/features/contacts/presentation/create_contact_screen/widgets/place_holder_avatar.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CreateContactModal extends StatefulWidget {
  const CreateContactModal({super.key});

  @override
  State<CreateContactModal> createState() => _CreateContactModalState();
}

class _CreateContactModalState extends State<CreateContactModal>
    with CreateContactModalMixin {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 30.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () => context.pop(),
                child: Text(
                  "Cancel",
                  style: AppTextTheme.titleLargeMedium.copyWith(
                    color: ColorPalette.primaryBlue,
                  ),
                ),
              ),
              Text("New Contact", style: AppTextTheme.headLineSmallExtraBold),
              ValueListenableBuilder(
                valueListenable: isDoneButtonEnabledNotifier,
                builder: (context, value, child) {
                  return TextButton(
                    onPressed: value ? doneBtnHandler : null,
                    child: Text(
                      "Done",
                      style: AppTextTheme.titleLargeBold.copyWith(
                        color: value
                            ? ColorPalette.primaryBlue
                            : ColorPalette.gray200,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          SizedBox(height: 48.h),
          ValueListenableBuilder<Uint8List?>(
            valueListenable: imageBytesNotifier,
            builder: (context, imageBytes, child) {
              if (imageBytes != null) {
                return ColorShadowedImageAvatar(
                  localeImageBytes: imageBytes,
                );
              } else {
                return PlaceHolderAvatar();
              }
            },
          ),
          ValueListenableBuilder<Uint8List?>(
            valueListenable: imageBytesNotifier,
            builder: (context, imageBytes, child) {
              return TextButton(
                onPressed: () => choosePhotoBtnHandler(context),
                child: Text(
                  imageBytes != null ? "Change Photo" : "Add Photo",
                  style: AppTextTheme.titleLargeBold.copyWith(
                    color: ColorPalette.primaryBlue,
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 24.h),
          CreateContactTextfield(
            controller: firstNameController,
            hintText: "First Name",
            onInputTextCheckInfo: checkUserInfoFilled,
          ),
          SizedBox(height: 8.h),
          CreateContactTextfield(
            controller: lastNameController,
            hintText: "Last Name",
            onInputTextCheckInfo: checkUserInfoFilled,
          ),
          SizedBox(height: 8.h),
          CreateContactTextfield(
            controller: phoneNumberController,
            hintText: "Phone Number",
            onInputTextCheckInfo: checkUserInfoFilled,
          ),
        ],
      ),
    );
  }
}
