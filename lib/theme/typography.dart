import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'color_themes.dart';

class AppTypography {
  AppTypography._();

  static const String fontFamily = 'Plus Jakarta Sans';
  static const double fontScale = 1.04;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;

  static TextStyle style({
    double? size,
    double? fontSize,
    Color? color,
    FontWeight weight = regular,
    FontWeight? fontWeight,
    double height = 1.3,
    double? letterSpacing,
    TextDecoration? decoration,
    Color? decorationColor,
    List<Shadow>? shadows,
    FontStyle? fontStyle,
    double? decorationThickness,
    bool? active,
    bool? isWaitlisted,
    bool? isSecondary,
    bool? isRead,
    bool? isActive,
  }) => GoogleFonts.getFont(
    fontFamily,
    fontSize: (size ?? fontSize ?? 14) * fontScale,
    fontWeight: fontWeight ?? weight,
    color: color ?? AppColors.textPrimary,
    height: height,
    letterSpacing: letterSpacing,
    decoration: decoration,
    decorationColor: decorationColor,
    shadows: shadows,
    fontStyle: fontStyle,
  );

  static TextStyle heading({
    required double size,
    Color color = AppColors.textPrimary,
    double height = 1.15,
    FontWeight? weight,
  }) => style(size: size, color: color, weight: weight ?? bold, height: height);

  static TextStyle cardTitle({
    required double size,
    Color color = AppColors.textPrimary,
    double height = 1.2,
  }) => style(size: size, color: color, weight: semiBold, height: height);

  static TextStyle body({
    required double size,
    Color color = AppColors.textBody,
    double height = 1.3,
  }) => style(size: size, color: color, weight: regular, height: height);

  static TextStyle label({
    required double size,
    Color color = AppColors.textPrimary,
  }) => style(size: size, color: color, weight: semiBold, height: 1.2);

  static TextStyle button({
    required double size,
    Color color = AppColors.textOnPrimary,
  }) => style(size: size, color: color, weight: semiBold, height: 1.2);

  static TextStyle navLabel({
    required double size,
    Color color = AppColors.navLabelInactive,
    bool selected = false,
  }) => style(size: size, color: color, weight: semiBold, height: 1.2);

  static TextTheme get textTheme => GoogleFonts.getTextTheme(fontFamily);

  static TextStyle bodyMedium({
    double fontSize = 14,
    Color? color,
    FontWeight? fontWeight,
  }) => style(
    size: fontSize / fontScale,
    color: color ?? AppColors.textPrimary,
    weight: fontWeight ?? medium,
  );

  static TextStyle headingLarge({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    double? height,
  }) => heading(
    size: fontSize ?? 28,
    color: color ?? AppColors.textPrimary,
    height: height ?? 1.2,
  ).copyWith(fontWeight: fontWeight);

  static TextStyle headingMedium({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) => cardTitle(
    size: fontSize ?? 22,
    color: color ?? AppColors.textPrimary,
  ).copyWith(fontWeight: fontWeight);

  static TextStyle headingLogin({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) => heading(
    size: fontSize ?? 32,
    color: color ?? AppColors.textPrimary,
  ).copyWith(fontWeight: fontWeight);

  static TextStyle subtitleLogin({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) => body(
    size: fontSize ?? 16,
    color: color ?? AppColors.textBody,
  ).copyWith(fontWeight: fontWeight);

  static TextStyle bodyLarge({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) => body(
    size: fontSize ?? 16,
    color: color ?? AppColors.textPrimary,
  ).copyWith(fontWeight: fontWeight);

  static TextStyle inputLabel({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) => label(
    size: fontSize ?? 14,
    color: color ?? AppColors.textPrimary,
  ).copyWith(fontWeight: fontWeight);

  static TextStyle inputText({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) => body(
    size: fontSize ?? 16,
    color: color ?? AppColors.textPrimary,
  ).copyWith(fontWeight: fontWeight);

  static TextStyle inputPlaceholder({Color? color, double? fontSize}) =>
      body(size: fontSize ?? 16, color: color ?? AppColors.textBody);

  static TextStyle buttonLarge({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) => button(
    size: fontSize ?? 18,
    color: color ?? AppColors.primary,
  ).copyWith(fontWeight: fontWeight);

  static TextStyle linkText({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) => style(
    size: fontSize ?? 14,
    color: color ?? AppColors.primary,
    weight: fontWeight ?? medium,
  );

  static TextStyle socialButtonText({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) => style(
    size: fontSize ?? 15,
    color: color ?? AppColors.textPrimary,
    weight: fontWeight ?? medium,
  );

  static TextStyle socialButtoniText({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) => style(
    size: fontSize ?? 19,
    color: color ?? AppColors.textPrimary,
    weight: fontWeight ?? bold,
  );
}
