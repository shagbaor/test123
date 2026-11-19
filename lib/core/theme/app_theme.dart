import 'package:flutter/material.dart';
import 'package:vorapicks/core/theme/app_colors.dart';
import 'package:vorapicks/core/theme/app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light =>
      _theme(brightness: Brightness.light, colors: AppColors.light);

  static ThemeData get dark =>
      _theme(brightness: Brightness.dark, colors: AppColors.dark);

  static ThemeData _theme({
    required Brightness brightness,
    required AppColors colors,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(AppColors.seedColorValue),
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.vpWhite,
      colorScheme: colorScheme,
      extensions: [colors],
      textTheme: AppTypography.textTheme().apply(
        bodyColor: AppTypography.defaultColor,
        displayColor: AppTypography.defaultColor,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: AppTypography.resolve().medium18,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colors.vpWhite,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      dividerTheme: DividerThemeData(color: colors.vpStroke),
    );
  }
}
