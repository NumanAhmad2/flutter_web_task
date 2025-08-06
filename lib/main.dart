import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:web_test_task/core/app_theme/app_theme.dart';
import 'package:web_test_task/features/sidebar/sidebar_provider/sidebar_provider.dart';
import 'package:web_test_task/routes/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => SidebarProvider())],
      child: ScreenUtilInit(
        minTextAdapt: true,
        splitScreenMode: true,
        designSize: const Size(1440, 1414),
        builder: (_, child) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'Web Test Task',
            theme: appTheme,
            routerConfig: router,
          );
        },
      ),
    );
  }
}
