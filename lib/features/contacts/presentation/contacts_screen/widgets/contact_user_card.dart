import 'package:cached_network_image/cached_network_image.dart';
import 'package:contacts/constants/assets.dart';
import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/features/contacts/domain/contact_user.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:contacts/utils/helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ContactUserCard extends StatelessWidget {
  final ContactUser user;
  final Function() onUserDeletion;
  final Function() onUserEdit;
  final Function()? searchPageTap;
  const ContactUserCard({
    super.key,
    required this.user,
    required this.onUserDeletion,
    required this.onUserEdit,
    this.searchPageTap,
  });

  @override
  Widget build(BuildContext context) {
    return Slidable(
      endActionPane: ActionPane(
        extentRatio: 0.3,
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (context) => onUserEdit(),
            backgroundColor: ColorPalette.blue500,
            foregroundColor: Colors.white,
            icon: Icons.edit,
          ),
          SlidableAction(
            onPressed: (context) => onUserDeletion(),
            backgroundColor: ColorPalette.redDelete,
            foregroundColor: Colors.white,
            icon: Icons.delete,
          ),
        ],
      ),
      child: ListTile(
        onTap: () {
          searchPageTap?.call();
          showContactProfileBottomSheet(user);
        },
        leading: Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 20.r,
              backgroundColor: ColorPalette.blue50,
              foregroundImage: user.profileImageUrl.isEmpty
                  ? null
                  : CachedNetworkImageProvider(user.profileImageUrl),
              child: Text(
                user.firstCharacter,
                style: AppTextTheme.titleMediumBold.copyWith(
                  color: ColorPalette.primaryBlue,
                ),
              ),
            ),
            Visibility(
              visible: user.isSavedDevice,
              child: Positioned(
                top: 25.h,
                left: 26.w,
                child: SvgPicture.asset(
                  Assets.telephone,
                  width: 16.w,
                  height: 16.h,
                ),
              ),
            ),
          ],
        ),
        title: Text(
          '${user.firstName} ${user.lastName}',
          style: AppTextTheme.titleMediumBold.copyWith(
            color: ColorPalette.gray900,
          ),
        ),
        subtitle: Text(
          user.phoneNumber,
          style: AppTextTheme.bodyMedium.copyWith(color: ColorPalette.gray500),
        ),
      ),
    );
  }
}
