import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:web_test_task/core/constants/image_paths/image_paths.dart';
import 'package:web_test_task/core/extension/color_extenstion.dart';
import 'package:web_test_task/core/extension/text_style_extension.dart';
import 'package:web_test_task/features/sidebar/widgets/rail_item.dart';
import 'package:web_test_task/features/sidebar/sidebar_provider/sidebar_provider.dart';

class SideBarWidget extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const SideBarWidget({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    log('side bar widget built');

    double railWidth = 266.w;

    return Scaffold(
      backgroundColor: context.whiteColor,
      appBar: AppBar(
        actions: [
          Container(
            padding: EdgeInsets.only(right: 48.w),
            height: 80.h,
            decoration: BoxDecoration(color: context.whiteColor),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset(
                  ImagePaths.notificationsIcon,
                  width: 28.w,
                  height: 28.h,
                ),

                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16.w),
                  width: 111.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(38.r),
                    color: context.greyColor.withValues(alpha: 0.1),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Image.asset(
                        ImagePaths.globeIcon,
                        width: 20.w,
                        height: 20.h,
                      ),
                      Text("EN", style: context.w400s14),
                      SizedBox(height: 18.h, child: VerticalDivider()),
                      Text("USD", style: context.w400s14),
                    ],
                  ),
                ),
                Container(
                  width: 68.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(38.r),
                    color: context.whiteColor.withValues(alpha: 0.1),
                    border: Border.all(width: 2.w, color: context.blackColor),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.person, size: 20.w, color: context.blackColor),
                      Icon(
                        Icons.keyboard_arrow_down_sharp,
                        size: 20.w,
                        color: context.blackColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Row(
        children: [
          SizedBox(
            width: railWidth,
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: Consumer<SidebarProvider>(
                builder: (context, sidebarProvider, child) {
                  return NavigationRail(
                    indicatorShape: RoundedRectangleBorder(),
                    indicatorColor: Colors.transparent,
                    labelType: NavigationRailLabelType.none,
                    minWidth: railWidth,
                    minExtendedWidth: railWidth,
                    useIndicator: true,
                    selectedIndex: navigationShell.currentIndex,
                    onDestinationSelected: (i) =>
                        context.go(sidebarProvider.routes[i]),
                    leading: Column(
                      children: [
                        Image.asset(
                          ImagePaths.logo,
                          width: 100.w,
                          height: 100.h,
                        ),
                        44.verticalSpace,
                        TextField(
                          decoration: InputDecoration(
                            hintText: 'Search...',
                            fillColor: context.greyColor.withValues(alpha: 0.1),
                            filled: true,
                            prefixIcon: Icon(
                              Icons.search,
                              color: context.blackColor,
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                    trailing: Column(
                      children: [
                        176.verticalSpace,
                        RailItem(
                          icon: ImagePaths.privacyPolicyIcon,
                          label: "Privacy Policy",
                          index: -2,
                          selected: false,
                          onTap: () {},
                        ),
                        16.verticalSpace,
                        RailItem(
                          isLogout: true,
                          icon: ImagePaths.logoutIcon,
                          label: "Logout",
                          index: 1,
                          selected: true,
                          onTap: () {},
                        ),
                      ],
                    ),
                    destinations: [
                      Destination(
                        index: 0,
                        icon: sidebarProvider.icons[0],
                        label: sidebarProvider.labels[0],
                        onTap: () => context.go(sidebarProvider.routes[0]),
                      ),
                      Destination(
                        index: 1,
                        icon: sidebarProvider.icons[1],
                        label: sidebarProvider.labels[1],
                        onTap: () => context.go(sidebarProvider.routes[1]),
                      ),
                      Destination(
                        index: 2,
                        icon: sidebarProvider.icons[2],
                        label: sidebarProvider.labels[2],
                        onTap: () => context.go(sidebarProvider.routes[2]),
                      ),
                      Destination(
                        index: 3,
                        icon: sidebarProvider.icons[3],
                        label: sidebarProvider.labels[3],
                        onTap: () => context.go(sidebarProvider.routes[3]),
                      ),
                      Destination(
                        index: 4,
                        icon: sidebarProvider.icons[4],
                        label: sidebarProvider.labels[4],
                        onTap: () => context.go(sidebarProvider.routes[4]),
                      ),

                      Destination(
                        index: 5,
                        icon: sidebarProvider.icons[5],
                        label: sidebarProvider.labels[5],
                        onTap: () => context.go(sidebarProvider.routes[5]),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),

          // Column(
          //   children: [
          Expanded(child: navigationShell),
          //   ],
          // ),
        ],
      ),
    );
  }
}
