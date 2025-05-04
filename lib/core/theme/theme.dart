// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData get data {
    return ThemeData(
        inputDecorationTheme: InputDecorationTheme(
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColor.primaryColor),
              borderRadius: BorderRadius.circular(8)),
          border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
              borderRadius: BorderRadius.circular(8)),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent),
              borderRadius: BorderRadius.circular(8)),
          fillColor: Color(0xfff9fafc),
          filled: true,
// border: InputBorder.none,
        ),
        textTheme: TextTheme(
            displayMedium: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.w700,
                color: Colors.black,
                height: 1.4),
            titleLarge: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.w700,
                color: Colors.black,
                height: 1.3),
            headlineSmall:
                TextStyle(fontSize: 19.0, color: Colors.black, height: 1.3),
            headlineMedium: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 17.0,
                color: Colors.black,
                height: 1.3),
            displaySmall: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w400 ,
                color: Color(0xff343434),
                height: 1.3),
            displayLarge: TextStyle(
                fontSize: 26.0,
                fontWeight: FontWeight.w300,
                color: Colors.black,
                height: 1.4),
            titleMedium: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.w400,
                color: AppColor.colorGray,
                height: 1.3),

            bodyMedium: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.w400,
                color: Colors.black,
                height: 1.2),
            bodyLarge: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.w400,
                color: Colors.black,
                height: 1.3),
            bodySmall: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w400,
                color: AppColor.colorGray,
                height: 1.2),
            labelLarge: TextStyle(fontSize: 16, color: AppColor.colorLightGray),
            labelSmall: TextStyle(fontSize: 16, color: Color(0xff707070))),
        cardTheme: CardTheme(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(16.0)))),
         bottomNavigationBarTheme: BottomNavigationBarThemeData(
            unselectedItemColor: Colors.grey,
            selectedItemColor: AppColor.primaryColor,
            type: BottomNavigationBarType.fixed),
        appBarTheme: AppBarTheme(
          backgroundColor: AppColor.primaryColor,
          elevation: 0  ,
          centerTitle: true
        ));
  }
}
