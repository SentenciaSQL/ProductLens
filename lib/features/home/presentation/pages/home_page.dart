import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:product_lens/app/localization/generated/app_localizations.dart';
import 'package:product_lens/app/router/app_routes.dart';
import 'package:product_lens/app/theme/app_spacing.dart';
import 'package:product_lens/core/constants/asset_paths.dart';
import 'package:product_lens/core/widgets/app_card.dart';
import 'package:product_lens/core/widgets/app_empty_state.dart';
import 'package:product_lens/core/widgets/app_search_field.dart';
import 'package:product_lens/core/widgets/brand_logo.dart';
import 'package:product_lens/core/widgets/gradient_backdrop.dart';
import 'package:product_lens/core/widgets/scan_action_button.dart';
import 'package:product_lens/core/widgets/section_header.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  String _greeting(AppLocalizations l10n) {
    final int hour = TimeOfDay.now().hour;
    if (hour < 12) {
      return l10n.homeGreetingMorning;
    }
    if (hour < 18) {
      return l10n.homeGreetingAfternoon;
    }
    return l10n.homeGreetingEvening;
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return GradientBackdrop(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          children: [
            const BrandLogo(showTagline: true, height: 42),
            const SizedBox(height: AppSpacing.lg),
            Text(
              _greeting(l10n),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              l10n.homeHeadline,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.homeSubtitle),
            const SizedBox(height: AppSpacing.lg),
            AppSearchField(
              readOnly: true,
              onTap: () => context.go(AppRoutes.explore),
            ),
            const SizedBox(height: AppSpacing.md),
            ScanActionButton(onPressed: () => context.push(AppRoutes.scan)),
            const SizedBox(height: AppSpacing.xl),
            SectionHeader(title: l10n.recentTitle),
            const SizedBox(height: AppSpacing.sm),
            AppCard(
              child: AppEmptyState(
                asset: AssetPaths.emptyHistory,
                title: l10n.recentTitle,
                message: l10n.recentEmpty,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            SectionHeader(title: l10n.favoritesTitle),
            const SizedBox(height: AppSpacing.sm),
            AppCard(
              onTap: () => context.go(AppRoutes.favorites),
              child: AppEmptyState(
                asset: AssetPaths.emptyFavorites,
                title: l10n.favoritesTitle,
                message: l10n.favoritesEmpty,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppCard(
              onTap: () => context.go(AppRoutes.explore),
              child: Row(
                children: [
                  const Icon(Icons.compare_arrows_rounded, size: 28),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.compareTitle,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(l10n.compareSubtitle),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
