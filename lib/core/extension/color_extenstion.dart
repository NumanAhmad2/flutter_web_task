import 'package:flutter/material.dart';
import 'package:web_test_task/core/app_colors/app_colors.dart';

extension ColorExtension on BuildContext {
  ColorScheme get _colorScheme => Theme.of(this).colorScheme;
  Color get blackColor => _colorScheme.onSurface;
  Color get redColor => _colorScheme.error;
  Color get whiteColor => _colorScheme.surface;
  Color get greyColor => _colorScheme.onSecondary;
  Color get greenColor => _colorScheme.secondary;
  Color get yellowColor => AppColors.yellowColor;
  Color get blueColor => AppColors.blueColor;
  Color get lightBlueColor => AppColors.lightBlueColor;
}
