import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContactSearchField extends StatelessWidget {
  final FocusNode focusNode;
  final Color iconColor;
  final TextEditingController controller;
  final ValueChanged<String> onChange;
  const ContactSearchField({
    super.key,
    required this.focusNode,
    required this.iconColor,
    required this.controller,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        cursorColor: ColorPalette.gray900,
        style: AppTextTheme.titleMediumBold.copyWith(
          color: ColorPalette.gray900,
        ),
        onChanged: onChange,
        decoration: InputDecoration(
          prefixIcon: Icon(CupertinoIcons.search, color: iconColor, size: 20.r),
          border: InputBorder.none,
          hintText: 'Search by name',
          hintStyle: AppTextTheme.titleMediumSemiBold.copyWith(
            color: ColorPalette.gray300,
          ),
        ),
      ),
    );
  }
}
