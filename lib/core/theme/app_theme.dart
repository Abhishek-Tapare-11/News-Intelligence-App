import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final lightColorScheme = ColorScheme.fromSeed(
  seedColor: const Color(0xFF1565C0),
  brightness: Brightness.light,
  primary: const Color(0xFF1565C0),
  onPrimary: Colors.white,
  surface: Colors.white,
  surfaceVariant: const Color(0xFFF8F9FC),
  onSurfaceVariant: const Color(0xFF424242),
);

final darkColorScheme = ColorScheme.fromSeed(
  seedColor: const Color(0xFF60A5FA),
  brightness: Brightness.dark,
  primary: const Color(0xFF60A5FA),
  onPrimary: const Color(0xFF0D1117),
  surface: const Color(0xFF0D1117),
  surfaceVariant: const Color(0xFF161B22),
  onSurfaceVariant: const Color(0xFFCBD5E1),
);

final appLightTheme = ThemeData(
  useMaterial3: true,
  colorScheme: lightColorScheme,
  scaffoldBackgroundColor: const Color(0xFFFAFAFA),
  cardTheme: CardThemeData(
    color: Colors.white,
    elevation: 1,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    shadowColor: Colors.black.withOpacity(0.08),
  ),
  textTheme: GoogleFonts.interTextTheme().apply(
    bodyColor: const Color(0xFF0D1117),
    displayColor: const Color(0xFF0D1117),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: true,
    foregroundColor: Color(0xFF0D1117),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    selectedItemColor: Color(0xFF1565C0),
    unselectedItemColor: Colors.grey,
    elevation: 8,
  ),
);

final appDarkTheme = ThemeData(
  useMaterial3: true,
  colorScheme: darkColorScheme,
  scaffoldBackgroundColor: const Color(0xFF0D1117),
  cardTheme: CardThemeData(
    color: const Color(0xFF161B22),
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    shadowColor: Colors.black.withOpacity(0.4),
  ),
  textTheme: GoogleFonts.interTextTheme().apply(
    bodyColor: const Color(0xFFF1F5F9),
    displayColor: const Color(0xFFF1F5F9),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: true,
    foregroundColor: Color(0xFFF1F5F9),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF161B22),
    selectedItemColor: Color(0xFF60A5FA),
    unselectedItemColor: Colors.grey,
    elevation: 8,
  ),
);

