import 'package:flutter/material.dart';
import 'package:news/core/theme/app_colors.dart';

abstract class AppTheme {
  static final ThemeData LightTheme = ThemeData(
      scaffoldBackgroundColor: AppColors.black,
    iconTheme: IconThemeData(color: AppColors.white,size: 30),
    dividerColor: AppColors.white,
    appBarTheme: AppBarThemeData(
      iconTheme: IconThemeData(
        color: AppColors.white,
        size: 30
      ),
      centerTitle: true,
      foregroundColor: AppColors.white,
      backgroundColor: Colors.transparent,
      titleTextStyle: TextStyle(color: AppColors.white,fontWeight: FontWeight.w600,fontSize: 20),
      surfaceTintColor: Colors.transparent,
    ),
    textTheme: TextTheme(
        bodyLarge: TextStyle(color: AppColors.white,fontSize: 24,fontWeight: FontWeight.bold),
        bodyMedium: TextStyle(color: AppColors.white,fontSize: 16,fontWeight: FontWeight.bold),
        bodySmall: TextStyle(color: AppColors.black,fontSize: 14,fontWeight: FontWeight.w500),
      titleLarge: TextStyle(color: AppColors.black,fontSize: 35,fontWeight: FontWeight.w500),
      titleMedium: TextStyle(color: AppColors.black,fontSize: 24,fontWeight: FontWeight.bold),
      titleSmall: TextStyle(color: AppColors.white,fontSize: 20,fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(color: AppColors.white,fontSize: 14,fontWeight: FontWeight.w500),
      headlineSmall: TextStyle(color: AppColors.gray,fontSize: 12,fontWeight: FontWeight.w500),




    )
  );
}