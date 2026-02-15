import 'package:flutter/cupertino.dart';
import 'package:islami/core/main_layout/main_layout.dart';
import 'package:islami/splash_screen/splash_screen.dart';
import 'package:islami/sura_details_screen/sura_details_screen.dart';

class RoutesManger {
  static const String splashRoute = '/splash';
  static const String mainRoute = '/main';
  static const String suraDetailsScreen = '/suraDetails';

  static Route? getRoute(RouteSettings settings) {
    switch (settings.name) {
      case splashRoute:
        return CupertinoPageRoute(builder: (context) => SplashScreen());
      case mainRoute:
        return CupertinoPageRoute(builder: (context) => MainLayout());
      case suraDetailsScreen:
        return CupertinoPageRoute(builder: (context) => SuraDetailsScreen(),settings: settings);
    }
  }
}
