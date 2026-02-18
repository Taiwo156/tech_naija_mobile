import 'package:flutter/material.dart';
import 'app_colours.dart';

class AppTheme {
  static final ThemeData primary = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColours.primary,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColours.primary,
      iconTheme: const IconThemeData(color: AppColours.secondary),
      titleTextStyle: TextStyle(color: AppColours.secondary, fontWeight: FontWeight.w500, fontSize: 18),
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColours.primary,
      selectedItemColor: AppColours.navBarSelected,
      unselectedItemColor: AppColours.navBarUnselected,
      type: .fixed,
      showUnselectedLabels: true,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal, fontSize: 10),
    ),
    colorScheme: const ColorScheme.dark(
      primary: AppColours.primary,
      onPrimary: AppColours.secondary,
      secondary: AppColours.secondary,
      onSecondary: AppColours.primary,
      surface: AppColours.background,
      onSurface: AppColours.primary,
      error: AppColours.destructive,
      onError: AppColours.destructiveForeground,
      outline: AppColours.border,
    ),
    cardTheme: const CardThemeData(color: AppColours.card, elevation: 0),
    dividerTheme: const DividerThemeData(color: AppColours.border, space: 1, thickness: 1),
  );
}
