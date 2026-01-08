import 'package:contacts/constants/assets.dart';
import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class AddPhotoModal extends StatelessWidget {
  const AddPhotoModal({
    super.key,
    required this.cameraBtnPressed,
    required this.galleryBtnPressed,
  });

  final Future<void> Function() cameraBtnPressed;
  final Future<void> Function() galleryBtnPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        SizedBox(height: 29.h),
        PhotoChooseBtn(
          iconAsset: Assets.camera,
          btnText: 'Camera',
          onPressed: cameraBtnPressed,
        ),
        SizedBox(height: 8.h),
        PhotoChooseBtn(
          iconAsset: Assets.gallery,
          btnText: 'Gallery',
          onPressed: galleryBtnPressed,
        ),
        SizedBox(height: 26.h),
        TextButton(
          onPressed: () => context.pop(),
          child: Text(
            "Cancel",
            style: AppTextTheme.titleLargeSemiBold.copyWith(
              color: ColorPalette.primaryBlue,
            ),
          ),
        ),
      ],
    );
  }
}

class PhotoChooseBtn extends StatelessWidget {
  final String iconAsset;
  final String btnText;
  final Future<void> Function() onPressed;
  const PhotoChooseBtn({
    super.key,
    required this.iconAsset,
    required this.btnText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(64.r),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(64.r),
        child: Container(
          width: 310.w,
          height: 56.h,
          decoration: BoxDecoration(
            border: Border.all(color: ColorPalette.gray950),
            borderRadius: BorderRadius.circular(64.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(iconAsset, width: 23.w, height: 23.w),
              //Icon(iconData, size: 23.r, color: ColorPalette.gray950),
              SizedBox(width: 8.w),
              Text(btnText, style: AppTextTheme.titleLargeSemiBold),
            ],
          ),
        ),
      ),
    );
  }
}
