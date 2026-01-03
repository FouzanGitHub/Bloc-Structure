import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../constants/colors.dart';

class AppTheme {
  static ThemeData getTheme(BuildContext context) {
    return ThemeData(
      fontFamily: "Montserrat",
      primaryColor: AppColors.primary,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      useMaterial3: true,
      dialogTheme: DialogThemeData(backgroundColor: AppColors.dialogTheme),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: AppColors.dialogTheme,
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: AppColors.dialogTheme,
      ),
      scaffoldBackgroundColor: AppColors.scaffold,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bg,
        shadowColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: AppColors.white,
          statusBarIconBrightness: Brightness.dark,
        ),
      ),
    );
  }
}
