import 'package:flutter/material.dart';
import 'package:masr_news/utils/styles.dart';
import 'package:masr_news/utils/styles.dart';
import 'app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: AppColors.blackColor,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.whiteColor,
    ),
    scaffoldBackgroundColor: AppColors.whiteColor,
    primaryColor: AppColors.whiteColor,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.blackColor),
      backgroundColor: AppColors.whiteColor,
    ),
    dividerColor: AppColors.blackColor,
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColors.blackColor, fontSize: 16),
      labelLarge: AppStyles.medium24Black,
      headlineLarge: AppStyles.bold16Black,
      headlineMedium: AppStyles.medium14Black,
    ),
    inputDecorationTheme: InputDecorationTheme(
      suffixIconColor: AppColors.blackColor,
      prefixIconColor: AppColors.blackColor,
      iconColor: AppColors.blackColor,
      filled: true,
      fillColor: AppColors.whiteColor,
      // contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.blackColor, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.blackColor, width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.blackColor, width: 2),
      ),
      hintStyle: AppStyles.medium12Gray,
      focusColor: AppColors.blackColor,
    ),

    indicatorColor: AppColors.blackColor,
  );
  static final ThemeData darkTheme = ThemeData(
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.whiteColor,
    ),
    primaryColor: AppColors.blackColor,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.whiteColor),
      backgroundColor: AppColors.blackColor,
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColors.whiteColor, fontSize: 16),
      labelLarge: AppStyles.medium24White,
      headlineLarge: AppStyles.bold16White,
      headlineMedium: AppStyles.medium14White,
    ),
    scaffoldBackgroundColor: AppColors.blackColor,
    dividerColor: AppColors.whiteColor,
    indicatorColor: AppColors.whiteColor,
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: AppColors.whiteColor,
    ),
    inputDecorationTheme: InputDecorationTheme(
      suffixIconColor: AppColors.whiteColor,

      prefixIconColor: AppColors.whiteColor,
      iconColor: AppColors.whiteColor,
      filled: true,
      fillColor: AppColors.blackColor,
      //contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.whiteColor, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.whiteColor, width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.whiteColor, width: 2),
      ),
      hintStyle: AppStyles.medium14White,
      focusColor: AppColors.whiteColor,
    ),
  );
}
