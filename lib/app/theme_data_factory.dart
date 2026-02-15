import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

abstract class ThemeDataFactory {
  static ThemeData buildLightTheme() {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.lightThemeSeed,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.lightPrimary,
          secondary: AppColors.lightSecondary,
          surface: AppColors.lightSurface,
          onSurface: AppColors.lightOnSurface,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.lightScaffoldBackground,
      highlightColor: AppColors.transparent,
      splashColor: AppColors.transparent,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.lightAppBarBackground,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: AppColors.lightCardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.lightCardBorder),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.lightAppBarBackground,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: AppColors.lightNavUnselected,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      dividerColor: AppColors.lightDivider,
    );
  }

  static ThemeData buildDarkTheme() {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.darkThemeSeed,
          brightness: Brightness.dark,
        ).copyWith(
          primary: AppColors.darkPrimary,
          secondary: AppColors.darkSecondary,
          tertiary: AppColors.darkTertiary,
          surface: AppColors.darkSurface,
          onSurface: AppColors.darkOnSurface,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.darkScaffoldBackground,
      highlightColor: AppColors.transparent,
      splashColor: AppColors.transparent,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkAppBarBackground,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: AppColors.darkCardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: AppColors.darkCardBorder.withValues(alpha: 0.4),
          ),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.darkNavBackground,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: AppColors.darkNavUnselected,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkButtonBackground,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      dividerColor: AppColors.darkDivider,
    );
  }
}
