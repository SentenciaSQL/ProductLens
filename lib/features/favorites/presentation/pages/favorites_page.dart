import 'package:flutter/material.dart';
import 'package:product_lens/app/localization/generated/app_localizations.dart';
import 'package:product_lens/app/theme/app_spacing.dart';
import 'package:product_lens/core/constants/asset_paths.dart';
import 'package:product_lens/core/widgets/app_card.dart';
import 'package:product_lens/core/widgets/app_empty_state.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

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
          Text(
            l10n.favoritesTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            child: AppEmptyState(
              asset: AssetPaths.emptyFavorites,
              title: l10n.favoritesTitle,
              message: l10n.favoritesEmpty,
            ),
          ),
        ],
      ),
    );
  }
}
