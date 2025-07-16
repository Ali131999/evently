import 'package:flutter/material.dart';

class App_Them {
  static const Color primary = Color(0xff5669FF);
  static const Color backgroundLite = Color(0xffF2FEFF);
  static const Color backgroundDarh = Color(0xff101127);
  static const Color black = Color(0xff1C1C1C);
  static const Color white = Color(0xffF2FEFF);
  static const Color gray = Color(0xff7B7B7B);
  static const Color red = Color(0xffFF5659);

  static ThemeData lightThem = ThemeData(
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: primary,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: white,
      unselectedItemColor: white,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primary,
      foregroundColor: white,
      shape: CircleBorder(side: BorderSide(width: 5,color: white,))
    ),
  );
  static ThemeData darkThem = ThemeData();
}
