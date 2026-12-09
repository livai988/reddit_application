import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reddit_application/core/enums/enum.dart' as app_theme;
import 'package:reddit_application/core/providers/shared_preferences_provider.dart';

final themeProvider = NotifierProvider<ThemeNotifier, ThemeData>(
  ThemeNotifier.new,
);

class ThemeNotifier extends Notifier<ThemeData> {
  static const _themeModeKey = 'themeMode';

  app_theme.ThemeMode _mode = app_theme.ThemeMode.dark;

  app_theme.ThemeMode get mode => _mode;

  @override
  ThemeData build() {
    final preferences = ref.read(sharedPreferencesProvider);
    final savedMode = preferences.getString(_themeModeKey);

    _mode = switch (savedMode) {
      'light' => app_theme.ThemeMode.light,
      _ => app_theme.ThemeMode.dark,
    };

    return _mode == app_theme.ThemeMode.dark
        ? Pallete.darkModeAppTheme
        : Pallete.lightModeAppTheme;
  }

  Future<void> setThemeMode(app_theme.ThemeMode mode) async {
    final preferences = ref.read(sharedPreferencesProvider);
    final saved = await preferences.setString(_themeModeKey, mode.name);
    if (!saved) {
      throw StateError('Could not save the selected theme');
    }

    _mode = mode;
    state = mode == app_theme.ThemeMode.dark
        ? Pallete.darkModeAppTheme
        : Pallete.lightModeAppTheme;
  }
}

class Pallete {
  // Colors
  static const blackColor = Color.fromRGBO(1, 1, 1, 1); // primary color
  static const greyColor = Color.fromRGBO(26, 39, 45, 1); // secondary color
  static const drawerColor = Color.fromRGBO(18, 18, 18, 1);
  static const whiteColor = Colors.white;
  static var redColor = Colors.red.shade500;
  static var blueColor = Colors.blue.shade300;

  // Themes
  static var darkModeAppTheme = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: blackColor,
    cardColor: greyColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: drawerColor,
      iconTheme: IconThemeData(color: whiteColor),
    ),
    drawerTheme: const DrawerThemeData(backgroundColor: drawerColor),
    colorScheme: ColorScheme.dark(primary: redColor, surface: drawerColor),
  );

  static var lightModeAppTheme = ThemeData.light().copyWith(
    scaffoldBackgroundColor: whiteColor,
    cardColor: greyColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: whiteColor,
      elevation: 0,
      iconTheme: IconThemeData(color: blackColor),
    ),
    drawerTheme: const DrawerThemeData(backgroundColor: whiteColor),

    colorScheme: ColorScheme.light().copyWith(
      primary: redColor,
      surface: whiteColor,
    ),
  );
}
