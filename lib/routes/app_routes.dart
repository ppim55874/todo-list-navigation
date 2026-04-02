import 'package:flutter/material.dart';
import '../screens/get_started_screen.dart';
import '../screens/main_screen.dart';
import '../screens/detail_screen.dart';

class AppRoutes {
  static const String getStarted = '/get-started';
  static const String main = '/main';
  static const String detail = '/detail';

  static final Map<String, WidgetBuilder> routes = {
    getStarted: (context) => const GetStartedScreen(),
    main: (context) => const MainScreen(),
    detail: (context) => const DetailScreen(),
  };
}