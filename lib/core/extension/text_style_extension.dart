import 'package:flutter/material.dart';

extension TextStyleExtension on BuildContext {
  TextTheme get _textStyleConstant => Theme.of(this).textTheme;
  TextStyle get w400s16 => _textStyleConstant.bodyMedium!;
  TextStyle get w500s18 => _textStyleConstant.bodySmall!;
  TextStyle get w500s14 => _textStyleConstant.titleLarge!;
  TextStyle get w700s26 => _textStyleConstant.titleMedium!;
  TextStyle get w400s14 => _textStyleConstant.titleSmall!;
}
