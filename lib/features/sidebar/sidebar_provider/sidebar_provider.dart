import 'package:flutter/material.dart';
import 'package:web_test_task/core/constants/image_paths/image_paths.dart';

class SidebarProvider extends ChangeNotifier {
  bool hovered = false;
  int hoveredIndex = -1;

  void setHovered(bool value) {
    hovered = value;
    notifyListeners();
  }

  void setHoveredIndex({required int index}) {
    hoveredIndex = index;
    notifyListeners();
  }

  final routes = const [
    '/dashboard',
    '/properties',
    '/bookings',
    '/users',
    '/disputes',
    '/settings',
  ];

  final icons = const [
    ImagePaths.dashboardIcon,
    ImagePaths.propertiesIcon,
    ImagePaths.userManagementIcon,
    ImagePaths.bookingIcon,
    ImagePaths.disputeIcon,
    ImagePaths.settingsIcon,
  ];

  final labels = const [
    'Dashboard',
    'Properties',
    'Bookings',
    'Users',
    'Disputes',
    'Settings',
  ];
}
