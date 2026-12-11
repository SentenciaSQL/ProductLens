import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:product_lens/core/constants/asset_paths.dart';
import 'package:product_lens/core/storage/local_preferences.dart';

class ThemeController extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    final String? stored = ref.watch(localPreferencesProvider).readString(
      PreferenceKeys.themeMode,
    );
    return switch (stored) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await ref.read(localPreferencesProvider).writeString(
      PreferenceKeys.themeMode,
      mode.name,
    );
  }
}

final themeControllerProvider = NotifierProvider<ThemeController, ThemeMode>(
  ThemeController.new,
);
