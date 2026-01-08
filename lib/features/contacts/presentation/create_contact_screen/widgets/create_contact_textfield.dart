import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateContactTextfield extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final Function() onInputTextCheckInfo;
  const CreateContactTextfield({
    super.key,
    required this.controller,
    required this.hintText,
    required this.onInputTextCheckInfo,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: AppTextTheme.titleMediumSemiBold,
      cursorColor: ColorPalette.gray950,
      onChanged: (value) {
        onInputTextCheckInfo();
      },
      decoration: InputDecoration(
        contentPadding: EdgeInsets.only(
          bottom: 12.h,
          top: 10.h,
          left: 16.w,
          right: 16.w,
        ),
        border: InputBorder.none,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: ColorPalette.gray100, width: 1.w),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: ColorPalette.gray950, width: 1.w),
        ),
        hintText: hintText,
        hintStyle: AppTextTheme.titleMediumSemiBold.copyWith(
          color: ColorPalette.gray400,
        ),
      ),
    );
  }
}
