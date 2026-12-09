import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reddit_application/core/enums/enum.dart' as app_theme;
import 'package:reddit_application/core/providers/shared_preferences_provider.dart';
import 'package:reddit_application/theme/pallete.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('restores the saved theme', () async {
    SharedPreferences.setMockInitialValues({'themeMode': 'light'});
    final preferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(container.dispose);

    expect(container.read(themeProvider).brightness, Brightness.light);
  });

  test('persists the selected theme', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(container.dispose);

    await container
        .read(themeProvider.notifier)
        .setThemeMode(app_theme.ThemeMode.light);

    expect(container.read(themeProvider).brightness, Brightness.light);
    expect(
      container.read(themeProvider.notifier).mode,
      app_theme.ThemeMode.light,
    );
    expect(preferences.getString('themeMode'), 'light');
  });

  test('defaults to dark theme when no preference is saved', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(container.dispose);

    expect(container.read(themeProvider).brightness, Brightness.dark);
    expect(
      container.read(themeProvider.notifier).mode,
      app_theme.ThemeMode.dark,
    );
  });
}
