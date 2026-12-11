import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:product_lens/app/localization/generated/app_localizations.dart';
import 'package:product_lens/app/router/app_routes.dart';
import 'package:product_lens/app/theme/app_spacing.dart';
import 'package:product_lens/core/constants/app_constants.dart';
import 'package:product_lens/core/constants/asset_paths.dart';
import 'package:product_lens/core/widgets/app_card.dart';
import 'package:product_lens/core/widgets/app_chip.dart';
import 'package:product_lens/core/widgets/app_empty_state.dart';
import 'package:product_lens/core/widgets/app_search_field.dart';
import 'package:product_lens/core/widgets/scan_action_button.dart';
import 'package:product_lens/core/widgets/section_header.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        children: [
          Text(l10n.exploreTitle, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.xs),
          Text(l10n.exploreSubtitle),
          const SizedBox(height: AppSpacing.lg),
          const AppSearchField(readOnly: true),
          const SizedBox(height: AppSpacing.md),
          ScanActionButton(onPressed: () => context.push(AppRoutes.scan)),
          const SizedBox(height: AppSpacing.xl),
          SectionHeader(title: l10n.exploreTitle),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final ProductCategory category in AppConstants.defaultCategories)
                AppFilterChip(
                  label: _labelFor(l10n, category),
                  icon: _iconFor(category),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            child: AppEmptyState(
              asset: AssetPaths.emptySearch,
              title: l10n.exploreTitle,
              message: l10n.exploreSubtitle,
            ),
          ),
        ],
      ),
    );
  }

  static String _labelFor(AppLocalizations l10n, ProductCategory category) {
    return switch (category) {
      ProductCategory.foodAndBeverages => l10n.categoryFood,
      ProductCategory.beautyAndPersonalCare => l10n.categoryBeauty,
      ProductCategory.healthAndWellness => l10n.categoryHealth,
      ProductCategory.household => l10n.categoryHousehold,
      ProductCategory.petProducts => l10n.categoryPets,
      ProductCategory.electronics => l10n.categoryElectronics,
      ProductCategory.other => l10n.categoryOther,
    };
  }

  static IconData _iconFor(ProductCategory category) {
    return switch (category) {
      ProductCategory.foodAndBeverages => Icons.restaurant_outlined,
      ProductCategory.beautyAndPersonalCare => Icons.spa_outlined,
      ProductCategory.healthAndWellness => Icons.favorite_outline,
      ProductCategory.household => Icons.home_outlined,
      ProductCategory.petProducts => Icons.pets_outlined,
      ProductCategory.electronics => Icons.devices_outlined,
      ProductCategory.other => Icons.category_outlined,
    };
  }
}
