import 'package:flutter/material.dart';

import '../../core/resources/colors_manager.dart';

class ThemeManager{
  static final ThemeData light=ThemeData(
      scaffoldBackgroundColor: ColorsManager.black,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: ColorsManager.gold,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: ColorsManager.white,
        unselectedItemColor: ColorsManager.black,
      ),
    appBarTheme: AppBarTheme(
        backgroundColor: ColorsManager.black,
        foregroundColor: ColorsManager.gold,
        centerTitle: true,
        titleTextStyle: TextStyle(fontSize: 20,color: ColorsManager.gold,fontWeight: FontWeight.w300),


    ),
  );
}