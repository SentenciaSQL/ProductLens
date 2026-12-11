import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:product_lens/core/constants/asset_paths.dart';
import 'package:product_lens/core/storage/local_preferences.dart';

class LocaleController extends Notifier<Locale> {
  static const supported = [Locale('en'), Locale('es')];

  @override
  Locale build() {
    final String? stored = ref.watch(localPreferencesProvider).readString(
      PreferenceKeys.localeCode,
    );
    return switch (stored) {
      'es' => const Locale('es'),
      _ => const Locale('en'),
    };
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    await ref.read(localPreferencesProvider).writeString(
      PreferenceKeys.localeCode,
      locale.languageCode,
    );
  }
}

final localeControllerProvider = NotifierProvider<LocaleController, Locale>(
  LocaleController.new,
);
