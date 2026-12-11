import 'package:flutter/material.dart';
import 'package:product_lens/app/localization/generated/app_localizations.dart';
import 'package:product_lens/app/theme/app_spacing.dart';

enum LegalKind { privacy, terms }

class LegalPage extends StatelessWidget {
  const LegalPage({super.key, required this.kind});

  final LegalKind kind;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final String title = kind == LegalKind.privacy
        ? l10n.privacyPolicy
        : l10n.terms;
    final String body = kind == LegalKind.privacy
        ? l10n.privacyBody
        : l10n.termsBody;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Text(body, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }
}
