import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/constants/text_sizes.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final class AppTextTheme {
  static TextStyle get headLineBold => GoogleFonts.mulish(
    fontSize: TextSizes.headline,
    fontWeight: FontWeight.w700,
    color: ColorPalette.gray950,
  );

  static TextStyle get headLineExtraBold => GoogleFonts.mulish(
    fontSize: TextSizes.headline,
    fontWeight: FontWeight.w800,
    color: ColorPalette.gray950,
  );

  static TextStyle get headLineSmallBold => GoogleFonts.mulish(
    fontSize: TextSizes.headlineSmall,
    fontWeight: FontWeight.w700,
    color: ColorPalette.gray950,
  );

  static TextStyle get headLineSmallExtraBold => GoogleFonts.mulish(
    fontSize: TextSizes.headlineSmall,
    fontWeight: FontWeight.w800,
    color: ColorPalette.gray950,
  );

  static TextStyle get titleLargeBold => GoogleFonts.mulish(
    fontSize: TextSizes.titleLarge,
    fontWeight: FontWeight.w700,
    color: ColorPalette.gray950,
  );

  static TextStyle get titleLargeSemiBold => GoogleFonts.mulish(
    fontSize: TextSizes.titleLarge,
    fontWeight: FontWeight.w600,
    color: ColorPalette.gray950,
  );

  static TextStyle get titleLargeMedium => GoogleFonts.mulish(
    fontSize: TextSizes.titleLarge,
    fontWeight: FontWeight.w500,
    color: ColorPalette.gray950,
  );

  static TextStyle get titleMediumBold => GoogleFonts.mulish(
    fontSize: TextSizes.titleMedium,
    fontWeight: FontWeight.bold,
    color: ColorPalette.gray950,
  );

  static TextStyle get titleMediumSemiBold => GoogleFonts.mulish(
    fontSize: TextSizes.titleMedium,
    fontWeight: FontWeight.w600,
    color: ColorPalette.gray950,
  );

  static TextStyle get titleMediumMedium => GoogleFonts.mulish(
    fontSize: TextSizes.titleMedium,
    fontWeight: FontWeight.w500,
    color: ColorPalette.gray950,
  );

  static TextStyle get titleMediumRegular => GoogleFonts.mulish(
    fontSize: TextSizes.titleMedium,
    fontWeight: FontWeight.w400,
    color: ColorPalette.gray950,
  );

  static TextStyle get bodyBold => GoogleFonts.mulish(
    fontSize: TextSizes.body,
    fontWeight: FontWeight.w700,
    color: ColorPalette.gray950,
  );

  static TextStyle get bodyMedium => GoogleFonts.mulish(
    fontSize: TextSizes.body,
    fontWeight: FontWeight.w500,
    color: ColorPalette.gray950,
  );

  static TextStyle get bodyRegular => GoogleFonts.mulish(
    fontSize: TextSizes.body,
    fontWeight: FontWeight.w400,
    color: ColorPalette.gray950,
  );
}
