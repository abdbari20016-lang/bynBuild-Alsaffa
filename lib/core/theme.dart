import 'package:flutter/material.dart';

const kBlue = Color(0xFF3A9BDC);
const kBlueDark = Color(0xFF1E6FA8);
const kBlueLight = Color(0xFFE8F5FD);

ThemeData buildTheme(Brightness b) {
  final dark = b == Brightness.dark;
  final scheme = ColorScheme.fromSeed(seedColor: kBlue, brightness: b).copyWith(
    primary: dark ? const Color(0xFF7CC4F2) : kBlueDark,
    surface: dark ? const Color(0xFF0E1621) : Colors.white,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: dark ? const Color(0xFF0E1621) : const Color(0xFFF7FBFE),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: dark ? const Color(0xFF0E1621) : const Color(0xFFF7FBFE),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: dark ? const Color(0xFF16212E) : Colors.white,
      indicatorColor: dark ? const Color(0xFF23384D) : kBlueLight,
    ),
  );
}
