import 'package:contacts/constants/assets.dart';
import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class ContactCreationSuccessScreen extends StatelessWidget {
  const ContactCreationSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsetsGeometry.only(left: 32.w, right: 32.w, top: 251.h),
        child: Column(
          children: [
            Lottie.asset(Assets.done, width: 96.w, height: 96.w),
            SizedBox(height: 24.h),
            Text("All Done !", style: AppTextTheme.headLineBold),
            SizedBox(height: 4.h),
            Text(
              "New contact saved 🎉",
              style: AppTextTheme.titleLargeMedium.copyWith(
                color: ColorPalette.gray900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
