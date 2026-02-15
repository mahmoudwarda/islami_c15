import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/config/theme/theme.dart';
import 'package:islami/core/routes_manager/routes_manger.dart';
class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(430, 932 ),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (Context, child)=>MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateRoute: RoutesManger.getRoute,
        initialRoute: RoutesManger.splashRoute,
        theme: ThemeManager.light,
      ),
    );
  }
}
