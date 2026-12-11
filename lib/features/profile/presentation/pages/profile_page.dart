import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:product_lens/app/localization/generated/app_localizations.dart';
import 'package:product_lens/app/localization/locale_controller.dart';
import 'package:product_lens/app/router/app_routes.dart';
import 'package:product_lens/app/theme/app_spacing.dart';
import 'package:product_lens/app/theme/theme_controller.dart';
import 'package:product_lens/core/constants/app_constants.dart';
import 'package:product_lens/core/widgets/app_card.dart';
import 'package:product_lens/core/widgets/brand_logo.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeMode themeMode = ref.watch(themeControllerProvider);
    final Locale locale = ref.watch(localeControllerProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        children: [
          Text(
            l10n.profileTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.lg),
          const AppCard(
            child: BrandLogo(
              style: BrandLogoStyle.lockup,
              showTagline: true,
              height: 48,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.appearance, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          SegmentedButton<ThemeMode>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(
                value: ThemeMode.system,
                label: Text(l10n.themeSystem),
                icon: const Icon(Icons.brightness_auto_rounded),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                label: Text(l10n.themeLight),
                icon: const Icon(Icons.light_mode_outlined),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                label: Text(l10n.themeDark),
                icon: const Icon(Icons.dark_mode_outlined),
              ),
            ],
            selected: {themeMode},
            onSelectionChanged: (selection) {
              ref
                  .read(themeControllerProvider.notifier)
                  .setThemeMode(selection.first);
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.language, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          SegmentedButton<Locale>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(
                value: const Locale('en'),
                label: Text(l10n.languageEnglish),
              ),
              ButtonSegment(
                value: const Locale('es'),
                label: Text(l10n.languageSpanish),
              ),
            ],
            selected: {locale},
            onSelectionChanged: (selection) {
              ref
                  .read(localeControllerProvider.notifier)
                  .setLocale(selection.first);
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            onTap: () => context.push(AppRoutes.privacy),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.privacy_tip_outlined),
              title: Text(l10n.privacyPolicy),
              trailing: const Icon(Icons.chevron_right_rounded),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppCard(
            onTap: () => context.push(AppRoutes.terms),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.article_outlined),
              title: Text(l10n.terms),
              trailing: const Icon(Icons.chevron_right_rounded),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.appVersion(AppConstants.appVersion),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
