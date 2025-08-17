import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'bottom_navigation_bar_style.dart';

class ThemeProvider {
  final ValueNotifier<bool> themeNotifier = ValueNotifier<bool>(true);

  bool get isDarkTheme => themeNotifier.value;

  FThemeData get currentTheme {
    if (themeNotifier.value) {
      return FThemes.zinc.dark.copyWith(
        bottomNavigationBarStyle: bottomNavigationBarStyle(
          colors: FThemes.zinc.dark.colors,
          typography: FThemes.zinc.dark.typography,
          style: FThemes.zinc.dark.style,
        ),
      );
    } else {
      return FThemes.zinc.light.copyWith(
        bottomNavigationBarStyle: bottomNavigationBarStyle(
          colors: FThemes.zinc.light.colors,
          typography: FThemes.zinc.light.typography,
          style: FThemes.zinc.light.style,
        ),
      );
    }
  }

  void toggleTheme() {
    themeNotifier.value = !themeNotifier.value;
  }

  void setTheme(bool isDark) {
    themeNotifier.value = isDark;
  }

  void dispose() {
    themeNotifier.dispose();
  }
}
