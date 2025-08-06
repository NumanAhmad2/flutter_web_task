import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:web_test_task/core/extension/color_extenstion.dart';
import 'package:web_test_task/core/extension/text_style_extension.dart';
import 'package:web_test_task/features/sidebar/sidebar_provider/sidebar_provider.dart';

class RailItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool selected;
  final int index;
  final VoidCallback onTap;
  final bool isLogout;

  const RailItem({
    super.key,
    required this.icon,
    required this.label,
    required this.index,
    required this.selected,
    required this.onTap,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    double height = 56.h;

    return Consumer<SidebarProvider>(
      builder: (context, sidebarProvider, child) {
        return MouseRegion(
          onEnter: (event) {
            sidebarProvider.setHovered(true);
            sidebarProvider.setHoveredIndex(index: index);
          },
          onExit: (event) {
            sidebarProvider.setHovered(false);
            sidebarProvider.setHoveredIndex(index: -1);
          },
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              height: height,
              margin: const EdgeInsets.symmetric(vertical: 2),
              decoration: BoxDecoration(
                color:
                    sidebarProvider.hovered &&
                        sidebarProvider.hoveredIndex == index &&
                        !selected
                    ? context.greyColor.withValues(alpha: 0.1)
                    : selected
                    ? isLogout
                          ? context.redColor
                          : context.blackColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: selected
                      ? isLogout
                            ? context.redColor
                            : context.blackColor
                      : sidebarProvider.hovered &&
                            sidebarProvider.hoveredIndex == index
                      ? context.greyColor.withValues(alpha: 0.1)
                      : Colors.transparent,
                  width: 1.5,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Image.asset(
                      icon,
                      width: 24.w,
                      height: 24.h,
                      color: selected
                          ? context.whiteColor
                          : sidebarProvider.hovered &&
                                sidebarProvider.hoveredIndex == index
                          ? context.blackColor
                          : context.greyColor,
                    ),
                    12.horizontalSpace,
                    Text(
                      label,
                      style: context.w400s16.copyWith(
                        color: selected
                            ? context.whiteColor
                            : sidebarProvider.hovered &&
                                  sidebarProvider.hoveredIndex == index
                            ? context.blackColor
                            : context.greyColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class Destination extends NavigationRailDestination {
  Destination({
    required String icon,
    required String label,
    required int index,
    required VoidCallback onTap,
  }) : super(
         icon: RailItem(
           index: index,
           icon: icon,
           label: label,
           selected: false,
           onTap: onTap,
         ),
         selectedIcon: RailItem(
           index: index,
           icon: icon,
           label: label,
           selected: true,
           onTap: onTap,
         ),
         label: const SizedBox.shrink(),
       );
}
