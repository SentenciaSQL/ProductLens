import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:product_lens/app/localization/generated/app_localizations.dart';
import 'package:product_lens/app/theme/app_colors.dart';
import 'package:product_lens/app/theme/app_radii.dart';
import 'package:product_lens/app/theme/app_spacing.dart';
import 'package:product_lens/core/constants/asset_paths.dart';
import 'package:product_lens/core/widgets/app_empty_state.dart';

class ScannerEntryPage extends StatelessWidget {
  const ScannerEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.scanTitle),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.close_rounded),
          tooltip: l10n.close,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          AspectRatio(
            aspectRatio: 3 / 4,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(AppRadii.xl),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.35),
                  width: 1.4,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AppEmptyState(
                    asset: AssetPaths.emptyScan,
                    title: l10n.scanTitle,
                    message: l10n.scanBody,
                  ),
                  IgnorePointer(
                    child: Align(
                      alignment: const Alignment(0, 0.72),
                      child: Container(
                        width: 220,
                        height: 2,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.accent.withValues(alpha: 0),
                              AppColors.accent,
                              AppColors.accent.withValues(alpha: 0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: l10n.scanManualHint,
              prefixIcon: const Icon(Icons.dialpad_rounded),
            ),
          ),
        ],
      ),
    );
  }
}
