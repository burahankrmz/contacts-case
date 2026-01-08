import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/features/contacts/cubit/contacts_cubit.dart';
import 'package:contacts/features/contacts/domain/contact_user.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DeleteContactSheet extends StatelessWidget {
  final ContactUser contactUser;
  const DeleteContactSheet({super.key, required this.contactUser});

  void deleteBtnHandler(BuildContext context) {
    context.pop();
    context.read<ContactsCubit>().deleteContact(contactUser);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      maintainBottomViewPadding: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Delete Contact",
            style: AppTextTheme.headLineSmallBold.copyWith(
              color: ColorPalette.gray900,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            "Are you sure you want to delete this contact?",
            style: AppTextTheme.titleMediumMedium.copyWith(
              color: ColorPalette.gray900,
            ),
          ),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
            child: Row(
              children: [
                Expanded(
                  child: _DeleteContactBtn(
                    btnText: "No",
                    btnColor: Colors.white,
                    textColor: ColorPalette.gray950,
                    onPressed: () => context.pop(),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: _DeleteContactBtn(
                    btnText: "Yes",
                    btnColor: ColorPalette.gray950,
                    textColor: Colors.white,
                    onPressed: () => deleteBtnHandler(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DeleteContactBtn extends StatelessWidget {
  final String btnText;
  final Color textColor;
  final Color btnColor;
  final Function() onPressed;
  const _DeleteContactBtn({
    required this.btnText,
    required this.textColor,
    required this.btnColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: btnColor,
      borderRadius: BorderRadius.circular(28.r),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28.r),
          border: BoxBorder.all(color: ColorPalette.gray950),
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(28.r),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 18.h),
            child: Center(
              child: Text(
                btnText,
                style: AppTextTheme.titleLargeSemiBold.copyWith(
                  color: textColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
