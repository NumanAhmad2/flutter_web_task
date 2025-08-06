import 'package:flutter/material.dart';

class ActivityCardModel {
  final String title;
  final String value;
  final String subtitle;
  final Color strokeColor;
  final Color dotColor;
  final Color gradientColor;

  ActivityCardModel({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.strokeColor,
    required this.dotColor,
    required this.gradientColor,
  });
}

List activityCardList = [
  ActivityCardModel(
    title: 'Active Users',
    value: '3632',
    subtitle: 'Overall last month',
    strokeColor: Colors.blue,
    dotColor: Colors.blue,
    gradientColor: Colors.blue,
  ),
  ActivityCardModel(
    title: 'Total Properties',
    value: '10k+',
    subtitle: 'Overall last month',
    strokeColor: Colors.red,
    dotColor: Colors.red,
    gradientColor: Colors.red,
  ),
  ActivityCardModel(
    title: 'Total Revenue',
    value: "\$900k",
    subtitle: 'Overall last month',
    strokeColor: Colors.green,
    dotColor: Colors.green,
    gradientColor: Colors.green,
  ),
];
