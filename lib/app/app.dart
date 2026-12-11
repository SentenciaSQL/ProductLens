import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:product_lens/app/localization/generated/app_localizations.dart';
import 'package:product_lens/app/localization/locale_controller.dart';
import 'package:product_lens/app/router/app_router.dart';
import 'package:product_lens/app/theme/app_theme.dart';
import 'package:product_lens/app/theme/theme_controller.dart';
import 'package:product_lens/core/constants/app_constants.dart';

class ProductLensApp extends ConsumerWidget {
  const ProductLensApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeMode themeMode = ref.watch(themeControllerProvider);
    final Locale locale = ref.watch(localeControllerProvider);
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
    );
  }
}
