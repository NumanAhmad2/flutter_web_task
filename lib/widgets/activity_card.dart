import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:web_test_task/core/extension/color_extenstion.dart';
import 'package:web_test_task/core/extension/text_style_extension.dart';

class ActivityCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final Color strokeColor;
  final Color dotColor;
  final Color gradientColor;
  const ActivityCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.strokeColor,
    required this.dotColor,
    required this.gradientColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      height: 252.5.h,
      width: 348.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.greyColor.withValues(alpha: 0.2),
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 7.h),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(5.8.r),
                  border: Border.all(
                    color: Colors.grey.withValues(alpha: 0.3),
                    width: 1.w,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Last Month',
                      style: context.w500s14.copyWith(
                        fontSize: 10.15.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Icon(
                      Icons.keyboard_arrow_down,
                      size: 14.sp,
                      color: context.blackColor,
                    ),
                  ],
                ),
              ),
              // Growth percentage
              Row(
                children: [
                  Icon(Icons.trending_up, color: Colors.green, size: 20.sp),
                  Text(
                    '30.5626%',
                    style: context.w400s14.copyWith(
                      color: context.greenColor,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
          18.verticalSpace,

          // Main content with chart
          Expanded(
            child: Row(
              children: [
                // Left side - Text content
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: context.w500s14.copyWith(fontSize: 16.sp),
                      ),
                      8.verticalSpace,
                      Text(value, style: context.w700s26),
                      8.verticalSpace,
                      Text(
                        subtitle,
                        style: context.w500s14.copyWith(
                          fontSize: 12.sp,
                          color: context.greyColor,
                        ),
                      ),
                    ],
                  ),
                ),

                // Right side - Chart
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 86.h,
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(show: false),
                        titlesData: FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        minX: 0,
                        maxX: 6,
                        minY: 0,
                        maxY: 6,
                        lineBarsData: [
                          LineChartBarData(
                            spots: const [
                              FlSpot(0, 2),
                              FlSpot(1, 4),
                              FlSpot(2, 3.5),
                              FlSpot(3, 3),
                              FlSpot(4, 5.5),
                              FlSpot(5, 4.5),
                              FlSpot(6, 8),
                            ],
                            isCurved: true,
                            curveSmoothness: 0.3,
                            color: strokeColor,
                            barWidth: 1.w,
                            isStrokeCapRound: true,
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) {
                                if (index == 0 || index == 6) {
                                  return FlDotCirclePainter(
                                    radius: 4.r,
                                    color: dotColor,
                                    strokeWidth: 2.w,
                                    strokeColor: Colors.white,
                                  );
                                }
                                return FlDotCirclePainter(
                                  radius: 0,
                                  color: Colors.transparent,
                                );
                              },
                            ),
                            belowBarData: BarAreaData(
                              show: true,
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  gradientColor.withValues(alpha: 1),
                                  gradientColor.withValues(alpha: 0.7),
                                  gradientColor.withValues(alpha: 0.5),
                                  gradientColor.withValues(alpha: 0.3),
                                  gradientColor.withValues(alpha: 0.1),
                                  gradientColor.withValues(alpha: 0.05),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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
