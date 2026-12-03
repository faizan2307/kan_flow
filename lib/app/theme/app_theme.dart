import 'package:flutter/material.dart';

/// The app's two Material 3 themes, both seeded from the same brand color so
/// light/dark stay visually consistent. Kept in one place so the seed color
/// is never duplicated (and drifts) across the codebase.
class AppTheme {
  AppTheme._();

  static const Color seed = Color(0xFF6366F1);

  static final ThemeData light = ThemeData(
    colorSchemeSeed: seed,
    useMaterial3: true,
  );

  static final ThemeData dark = ThemeData(
    colorSchemeSeed: seed,
    brightness: Brightness.dark,
    useMaterial3: true,
  );
}
