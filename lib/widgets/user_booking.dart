import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:web_test_task/core/extension/color_extenstion.dart';
import 'package:web_test_task/core/extension/text_style_extension.dart';

class RecentBookingsTable extends StatelessWidget {
  final String tableTitle;
  final String column1Name;
  final String column2Name;
  final String column3Name;
  final String column4Name;
  final String column5Name;
  final String column6Name;
  final bool isNewUserRegistration;
  const RecentBookingsTable({
    super.key,
    required this.tableTitle,
    required this.column1Name,
    required this.column2Name,
    required this.column3Name,
    required this.column4Name,
    required this.column5Name,
    required this.column6Name,
    this.isNewUserRegistration = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
          // Header Section
          BuildHeader(tableTitle: tableTitle),

          // Table Content
          BuildTable(
            column1Name: column1Name,
            column2Name: column2Name,
            column3Name: column3Name,
            column4Name: column4Name,
            column5Name: column5Name,
            column6Name: column6Name,
            isNewUserRegistration: isNewUserRegistration,
          ),

          // Pagination
          BuildPagination(),
        ],
      ),
    );
  }
}

class BuildHeader extends StatelessWidget {
  final String tableTitle;
  const BuildHeader({super.key, required this.tableTitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
      child: Row(
        children: [
          // Title
          Text(tableTitle, style: context.w500s18),

          const Spacer(),

          // Search Bar
          SizedBox(
            width: 427.w,
            child: TextField(
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                isDense: true,
                hintText: 'Search...',
                fillColor: context.greyColor.withValues(alpha: 0.05),
                filled: true,
                prefixIcon: Icon(Icons.search, color: context.blackColor),
                border: OutlineInputBorder(borderSide: BorderSide.none),
                suffixIcon: SizedBox(
                  width: 43.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Center(
                        child: Text(
                          "⌘ F    ",
                          style: context.w400s14.copyWith(
                            color: context.greyColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          16.horizontalSpace,

          // Today Button
          Container(
            height: 45.h,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: context.greyColor.withValues(alpha: 0.3),
                width: 1.w,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Today', style: context.w400s14),
                SizedBox(width: 8.w),
                Icon(Icons.calendar_today_outlined, size: 16.sp),
              ],
            ),
          ),

          12.horizontalSpace,

          // Export Button
          Container(
            height: 44.h,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Export',
                  style: context.w400s14.copyWith(color: context.whiteColor),
                ),
                SizedBox(width: 8.w),
                Icon(Icons.send_outlined, size: 16.sp, color: Colors.white),
              ],
            ),
          ),
          12.horizontalSpace,
          Icon(Icons.more_vert, size: 20.sp, color: context.greyColor),
        ],
      ),
    );
  }
}

class BuildTable extends StatelessWidget {
  final String column1Name;
  final String column2Name;
  final String column3Name;
  final String column4Name;
  final String column5Name;
  final String column6Name;
  final bool isNewUserRegistration;
  const BuildTable({
    super.key,
    required this.column1Name,
    required this.column2Name,
    required this.column3Name,
    required this.column4Name,
    required this.column5Name,
    required this.column6Name,
    this.isNewUserRegistration = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: context.greyColor.withValues(alpha: 0.05),
            border: Border(
              top: BorderSide(
                color: context.greyColor.withValues(alpha: 0.2),
                width: 1.w,
              ),
              bottom: BorderSide(
                color: context.greyColor.withValues(alpha: 0.2),
                width: 1.w,
              ),
            ),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 205.w,
                child: Text(
                  column1Name,
                  style: context.w500s14.copyWith(
                    fontSize: 12.sp,
                    fontFamily: GoogleFonts.inter().fontFamily,
                    color: context.greyColor.withValues(alpha: 0.7),
                  ),
                ),
              ),
              SizedBox(
                width: 161.w,
                child: Text(
                  column2Name,
                  style: context.w500s14.copyWith(
                    fontSize: 12.sp,
                    fontFamily: GoogleFonts.inter().fontFamily,
                    color: context.greyColor.withValues(alpha: 0.7),
                  ),
                ),
              ),
              SizedBox(
                width: 143.w,
                child: Text(
                  column3Name,
                  style: context.w500s14.copyWith(
                    fontSize: 12.sp,
                    fontFamily: GoogleFonts.inter().fontFamily,
                    color: context.greyColor.withValues(alpha: 0.7),
                  ),
                ),
              ),
              SizedBox(
                width: 143.w,
                child: Text(
                  column4Name,
                  style: context.w500s14.copyWith(
                    fontSize: 12.sp,
                    fontFamily: GoogleFonts.inter().fontFamily,
                    color: context.greyColor.withValues(alpha: 0.7),
                  ),
                ),
              ),
              SizedBox(
                width: 204.w,
                child: Row(
                  children: [
                    Text(
                      column5Name,
                      style: context.w500s14.copyWith(
                        fontSize: 12.sp,
                        fontFamily: GoogleFonts.inter().fontFamily,
                        color: context.greyColor.withValues(alpha: 0.7),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(
                      Icons.arrow_downward,
                      size: 16.sp,
                      color: context.greyColor.withValues(alpha: 0.7),
                    ),
                  ],
                ),
              ),
              if (!isNewUserRegistration)
                SizedBox(
                  width: 180.w,
                  child: Text(
                    column6Name,
                    style: context.w500s14.copyWith(
                      fontSize: 12.sp,
                      fontFamily: GoogleFonts.inter().fontFamily,
                      color: context.greyColor.withValues(alpha: 0.7),
                    ),
                  ),
                ),
            ],
          ),
        ),

        // Table Rows
        BuildTableRow(
          name: 'Olivia Daddario',
          status: isNewUserRegistration ? 'Guest' : 'Completed',
          price: isNewUserRegistration ? 'Jan 13, 2022' : '\$633.00',
          capacity: isNewUserRegistration
              ? "Userefandax1234@gmail.com"
              : '60 (Seated)',
          duration: '24 May - 28 May 2024',
          statusColor: isNewUserRegistration
              ? context.lightBlueColor
              : Colors.green,
          isNewUserRegistration: isNewUserRegistration,
        ),
        BuildTableRow(
          name: 'Jack Paul',
          status: isNewUserRegistration ? 'Guest' : 'In Progress',
          price: isNewUserRegistration ? 'Jan 13, 2022' : '\$231.00',
          capacity: isNewUserRegistration
              ? "Userefandax1234@gmail.com"
              : '60 (Seated)',
          duration: '24 May - 28 May 2024',
          statusColor: isNewUserRegistration
              ? context.lightBlueColor
              : Colors.orange,
          isNewUserRegistration: isNewUserRegistration,
        ),
        BuildTableRow(
          name: 'Mr Aalexandar',
          status: isNewUserRegistration ? 'Host' : 'Cancelled',
          price: isNewUserRegistration ? 'Jan 13, 2022' : '\$260.00',
          capacity: isNewUserRegistration
              ? "Userefandax1234@gmail.com"
              : '60 (Seated)',
          duration: '24 May - 28 May 2024',
          statusColor: isNewUserRegistration ? Colors.orange : Colors.red,
          isNewUserRegistration: isNewUserRegistration,
        ),
        BuildTableRow(
          name: 'Arnold Archer',
          status: isNewUserRegistration ? 'Guest' : 'Completed',
          price: isNewUserRegistration ? 'Jan 13, 2022' : '\$900.00',
          capacity: isNewUserRegistration
              ? "Userefandax1234@gmail.com"
              : '60 (Seated)',
          duration: '24 May - 28 May 2024',
          isNewUserRegistration: isNewUserRegistration,
          statusColor: isNewUserRegistration
              ? context.lightBlueColor
              : Colors.green,
        ),
      ],
    );
  }
}

class BuildTableRow extends StatelessWidget {
  final String name;
  final String status;
  final String price;
  final String capacity;
  final String duration;
  final Color statusColor;
  final bool isNewUserRegistration;
  const BuildTableRow({
    super.key,
    required this.name,
    required this.status,
    required this.price,
    required this.capacity,
    required this.duration,
    required this.statusColor,
    required this.isNewUserRegistration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: context.greyColor.withValues(alpha: 0.1),
            width: 1.w,
          ),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 200.w,
            child: Text(
              name,
              style: context.w500s14.copyWith(
                fontFamily: GoogleFonts.inter().fontFamily,
              ),
            ),
          ),
          SizedBox(
            width: 161.w,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: 93.w,
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 7.h),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8.w,
                      height: 8.h,
                      decoration: BoxDecoration(
                        color: statusColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Text(
                      status,
                      style: context.w500s14.copyWith(
                        color: statusColor,
                        fontSize: 12.sp,
                        fontFamily: GoogleFonts.inter().fontFamily,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(
            width: 143.w,
            child: Text(
              price,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
                color: context.greyColor.withValues(alpha: 0.8),
              ),
            ),
          ),
          SizedBox(
            width: 143.w,
            child: Text(
              capacity,
              style: TextStyle(
                fontSize: 15.sp,
                color: context.greyColor.withValues(alpha: 0.7),
              ),
            ),
          ),

          SizedBox(
            width: 204.w,
            child: Text(
              duration,
              style: TextStyle(
                fontSize: 15.sp,
                color: context.greyColor.withValues(alpha: 0.7),
              ),
            ),
          ),

          SizedBox(
            width: 180.w,
            child: Row(
              children: [
                Text(
                  'View Booking Details',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                SizedBox(width: 8.w),
                Icon(Icons.arrow_forward, size: 16.sp, color: Colors.black),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BuildPagination extends StatelessWidget {
  const BuildPagination({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Row(
        children: [
          // Previous Button
          Container(
            height: 40.h,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: context.greyColor.withValues(alpha: 0.3),
                width: 1.w,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.arrow_back,
                  size: 16.sp,
                  color: context.greyColor.withValues(alpha: 0.7),
                ),
                SizedBox(width: 8.w),
                Text(
                  'Previous',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: context.greyColor.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          // Page Numbers
          Row(
            children: [
              BuildPageNumber('1', true),
              SizedBox(width: 8.w),
              BuildPageNumber('2', false),
              SizedBox(width: 8.w),
              BuildPageNumber('3', false),
              SizedBox(width: 8.w),
              Text(
                '...',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: context.greyColor.withValues(alpha: 0.4),
                ),
              ),
              SizedBox(width: 8.w),
              BuildPageNumber('8', false),
              SizedBox(width: 8.w),
              BuildPageNumber('9', false),
              SizedBox(width: 8.w),
              BuildPageNumber('10', false),
            ],
          ),

          const Spacer(),

          // Next Button
          Container(
            height: 40.h,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: context.greyColor.withValues(alpha: 0.3),
                width: 1.w,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Next',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                SizedBox(width: 8.w),
                Icon(Icons.arrow_forward, size: 16.sp, color: Colors.black),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BuildPageNumber extends StatelessWidget {
  final String number;
  final bool isActive;
  const BuildPageNumber(this.number, this.isActive, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36.w,
      height: 36.h,
      decoration: BoxDecoration(
        color: isActive ? Colors.black : Colors.transparent,
        borderRadius: BorderRadius.circular(8.r),
        border: isActive
            ? null
            : Border.all(
                color: context.greyColor.withValues(alpha: 0.2),
                width: 1.w,
              ),
      ),
      child: Center(
        child: Text(
          number,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: isActive
                ? Colors.white
                : context.greyColor.withValues(alpha: 0.7),
          ),
        ),
      ),
    );
  }
}
