import 'package:flutter/material.dart';
import 'package:unping_ui/unping_ui.dart';

final ThemeData appTheme = ThemeData(
  useMaterial3: true,

  // Color scheme derived from Unping base colors
  colorScheme: ColorScheme.fromSeed(
    seedColor: UiColors.primary,
    primary: UiColors.primary,
    secondary: UiColors.secondary,
    surface: UiColors.neutral900,
    onPrimary: UiColors.background,
    onSurface: UiColors.background,
    brightness: Brightness.dark,
  ),

  scaffoldBackgroundColor: UiColors.background,

  // Text Theme from UiTypography
  textTheme: TextTheme(
    bodyLarge: UiTextStyles.bodyLarge,
    bodyMedium: UiTextStyles.bodyMedium,
    bodySmall:UiTextStyles.bodySmall,
    titleLarge: UiTextStyles.headlineLarge,
    titleMedium: UiTextStyles.headlineMedium,
    titleSmall: UiTextStyles.headlineSmall,
    labelLarge: UiTextStyles.labelLarge,
    labelMedium: UiTextStyles.labelMedium,
    labelSmall: UiTextStyles.labelSmall,
  ),

  // Input decoration default style (to match BaseInput)
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: UiColors.background,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UiRadius.sm),
      borderSide: BorderSide(color: UiColors.background),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UiRadius.sm),
      borderSide: BorderSide(color: UiColors.background),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UiRadius.sm),
      borderSide: BorderSide(color: UiColors.neutral400),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UiRadius.sm),
      borderSide: BorderSide(color: UiColors.error),
    ),
    contentPadding: const EdgeInsets.symmetric(
      vertical: 14,
      horizontal: 16,
    ),
  ),

  // Buttons Framework Style
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: UiColors.primary,
      foregroundColor: UiColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UiRadius.md),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      textStyle: UiTextStyles.bodyLarge,
    ),
  ),

  cardTheme: CardThemeData(
    color: UiColors.neutral900,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(UiRadius.md),
    ),
  ),

  appBarTheme: AppBarTheme(
    backgroundColor: UiColors.neutral900,
    elevation: 0,
    titleTextStyle: UiTextStyles.bodyLarge ,
    iconTheme: IconThemeData(color: UiColors.onSurface),
  ),
);
