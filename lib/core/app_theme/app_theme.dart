import 'package:flutter/material.dart';
import 'package:web_test_task/core/app_colors/app_colors.dart';
import 'package:web_test_task/core/text_style_constant/text_style_constant.dart';

final appTheme = ThemeData(
  colorScheme: ColorScheme(
    primary: AppColors.blueColor,
    onPrimary: AppColors.whiteColor,
    secondary: AppColors.greenColor,
    onSecondary: AppColors.greyColor,
    surface: AppColors.whiteColor,
    onSurface: AppColors.blackColor,
    error: AppColors.redColor,
    onError: AppColors.whiteColor,
    brightness: Brightness.light,
  ),
  textTheme: TextTheme(
    bodyMedium: TextStyleConstant.w400s16,
    bodySmall: TextStyleConstant.w500s18,
    titleLarge: TextStyleConstant.w500s14,
    titleMedium: TextStyleConstant.w700s26,
    titleSmall: TextStyleConstant.w400s14,
  ),
);
