



import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/custom_colors.dart';

abstract final class AppTheme {
  // The FlexColorScheme defined light mode ThemeData.
  static ThemeData light = FlexThemeData.light(

    // User defined custom colors made with FlexSchemeColor() API.
    colors: const FlexSchemeColor(
      primary: Color(0xFF02396E),
      primaryContainer: Color(0xFF02396E),
      secondary: Color(0xFF1A8918),
      secondaryContainer: Color(0xFF1A8918),
      tertiary: Color(0xFFF44336),
      tertiaryContainer: Color(0xFFF44336),
      appBarColor: Color(0xFF1A8918),
      error: Color(0xFFB00020),
      errorContainer: Color(0xFFB00020),
    ),
    // Component theme configurations for light mode.
    subThemesData: const FlexSubThemesData(

      interactionEffects: true,
      tintedDisabledControls: true,
      useMaterial3Typography: false,
      useM2StyleDividerInM3: true,
      inputDecoratorIsFilled: true,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      alignedDropdown: true,
      navigationRailUseIndicator: true,
    ),
    // Direct ThemeData properties.
    visualDensity: FlexColorScheme.comfortablePlatformDensity,
    cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
    useMaterial3: false,
    fontFamily: GoogleFonts.lato().fontFamily,
  ).copyWith(
    scrollbarTheme: const ScrollbarThemeData().copyWith(
      thumbColor: MaterialStateProperty.all(Colors.grey[600]),
    ),
    textTheme: GoogleFonts.latoTextTheme(TextTheme(
      headlineLarge: TextStyle(
        fontSize: 36,
        color: CustomColors.rgba9898981,
        fontWeight: FontWeight.w700,
        letterSpacing: 1,
      ),
      headlineSmall:  TextStyle(
        fontSize: 24,
        color: CustomColors.rgba0001,
        fontWeight: FontWeight.w500,
        letterSpacing: 1,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        color: CustomColors.rgba9898981,
        fontWeight: FontWeight.w700,
        letterSpacing: 1,
      ),
      titleSmall: TextStyle(
        fontSize: 16,
        color: CustomColors.rgba9898981,
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: CustomColors.rgba9898981,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        fontSize: 12,
        color: CustomColors.rgba9898981,
        fontWeight: FontWeight.w600,
      ),
      bodySmall: TextStyle(
        fontSize: 13,
        color: CustomColors.rgba9898981,
        fontWeight: FontWeight.w500,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        color: CustomColors.rgba9898981,
        fontWeight: FontWeight.w300,
        letterSpacing: 0,
      ),
    )),
  );

  // The FlexColorScheme defined dark mode ThemeData.
  static ThemeData dark = FlexThemeData.dark(
    // User defined custom colors made with FlexSchemeColor() API.

    //  appBarBackground: ,
    // User defined custom colors made with FlexSchemeColor() API.
    colors: const FlexSchemeColor(
      primary: Color(0xFF9FC9FF),
      primaryContainer: Color(0xFF00325B),
      primaryLightRef: Color(0xFF02396E), // The color of light mode primary
      secondary: Color(0xFF1A8918),
      secondaryContainer: Color(0xFF1A8918),
      secondaryLightRef: Color(0xFF1A8918), // The color of light mode secondary
      tertiary: Color(0xFFF44336),
      tertiaryContainer: Color(0xFFF44336),
      tertiaryLightRef: Color(0xFFF44336), // The color of light mode tertiary
      appBarColor: Color(0xFF1A8918),
      error: Color(0xFFFFB4AB),
      errorContainer: Color(0xFF93000A),
    ),
    // Component theme configurations for dark mode.
    subThemesData: const FlexSubThemesData(

      interactionEffects: true,
      tintedDisabledControls: true,
      blendOnColors: true,
      useMaterial3Typography: false,
      useM2StyleDividerInM3: true,
      inputDecoratorIsFilled: true,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      alignedDropdown: true,
      navigationRailUseIndicator: true,
    ),
    // Direct ThemeData properties.

    visualDensity: FlexColorScheme.comfortablePlatformDensity,
    cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
    useMaterial3: false,
    fontFamily: GoogleFonts.lato().fontFamily,
  ).copyWith(
    scrollbarTheme: const ScrollbarThemeData().copyWith(
      thumbColor: MaterialStateProperty.all(Colors.grey[600]),
    ),
    textTheme: GoogleFonts.latoTextTheme(Typography.material2018().white),
  );
}
