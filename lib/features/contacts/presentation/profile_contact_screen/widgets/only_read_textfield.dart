import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnlyReadTextfield extends StatelessWidget {
  final String fieldValue;
  const OnlyReadTextfield({super.key, required this.fieldValue});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: TextFormField(
        initialValue: fieldValue,
        readOnly: true,
        style: AppTextTheme.titleMediumSemiBold,
        cursorColor: ColorPalette.gray950,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.only(
            bottom: 12.h,
            top: 10.h,
            left: 16.w,
            right: 16.w,
          ),
          enabled: false,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: ColorPalette.gray100, width: 1.w),
          ),
        ),
      ),
    );
  }
}
