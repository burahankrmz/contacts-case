import 'package:contacts/constants/color_palette.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlaceHolderAvatar extends StatelessWidget {
  const PlaceHolderAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 48.r,
      backgroundColor: Colors.white,
      child: Icon(
        CupertinoIcons.person_circle_fill,
        size: 96.r,
        color: ColorPalette.gray200,
      ),
    );
  }
}
