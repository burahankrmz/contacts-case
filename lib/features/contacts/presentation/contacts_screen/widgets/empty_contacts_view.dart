import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:contacts/utils/helpers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyContactsView extends StatelessWidget {
  const EmptyContactsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 116.h),
        Icon(
          CupertinoIcons.person_circle_fill,
          size: 72.r,
          color: ColorPalette.gray200,
        ),
        SizedBox(height: 8.h),
        Text('No Contacts', style: AppTextTheme.headLineBold),
        SizedBox(height: 4.h),
        Text(
          "Contacts you’ve added will appear here.",
          style: AppTextTheme.titleLargeMedium,
        ),
        SizedBox(height: 16.h),
        TextButton(
          onPressed: () => showCreateContactModalBottomSheet(context),
          child: Text(
            "Create New Contact",
            style: AppTextTheme.titleLargeBold.copyWith(
              color: ColorPalette.primaryBlue,
            ),
          ),
        ),
      ],
    );
  }
}
