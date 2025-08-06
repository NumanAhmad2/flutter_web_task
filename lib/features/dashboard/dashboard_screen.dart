import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:web_test_task/core/extension/color_extenstion.dart';
import 'package:web_test_task/features/dashboard/dashboard_models/activity_card_model.dart';
import 'package:web_test_task/widgets/activity_card.dart';
import 'package:web_test_task/widgets/user_booking.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.greyColor.withValues(alpha: 0.02),
      body: Padding(
        padding: EdgeInsets.only(right: 48.w, left: 40.w, top: 31.h),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ...List.generate(activityCardList.length, (index) {
                  final activityCard = activityCardList[index];
                  return ActivityCard(
                    title: activityCard.title,
                    value: activityCard.value,
                    subtitle: activityCard.subtitle,
                    strokeColor: activityCard.strokeColor,
                    dotColor: activityCard.dotColor,
                    gradientColor: activityCard.gradientColor,
                  );
                }),
              ],
            ),
            19.verticalSpace,
            RecentBookingsTable(
              tableTitle: "Recent Bookings",
              column1Name: "Name",
              column2Name: "Status",
              column3Name: "Price",
              column4Name: "Capacity",
              column5Name: "Duration",
              column6Name: "Action",
            ),
            19.verticalSpace,
            RecentBookingsTable(
              tableTitle: "New User Registrations",
              column1Name: "Name",
              column2Name: "Category",
              column3Name: "Join Date",
              column4Name: "Email",
              column5Name: "Action",
              column6Name: "Details",
              isNewUserRegistration: true,
            ),
            19.verticalSpace,
          ],
        ),
      ),
    );
  }
}
