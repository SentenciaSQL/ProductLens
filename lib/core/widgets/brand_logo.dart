import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:product_lens/app/theme/app_colors.dart';
import 'package:product_lens/core/constants/app_constants.dart';
import 'package:product_lens/core/constants/asset_paths.dart';

enum BrandLogoStyle { mark, compact, lockup }

class BrandLogo extends StatelessWidget {
  const BrandLogo({
    super.key,
    this.style = BrandLogoStyle.lockup,
    this.height = 36,
    this.showTagline = false,
    this.lightMark = false,
  });

  final BrandLogoStyle style;
  final double height;
  final bool showTagline;
  final bool lightMark;

  @override
  Widget build(BuildContext context) {
    final String asset = switch (style) {
      BrandLogoStyle.mark =>
        lightMark ? AssetPaths.logoMarkLight : AssetPaths.logoMark,
      BrandLogoStyle.compact => AssetPaths.logoCompact,
      BrandLogoStyle.lockup =>
        lightMark ? AssetPaths.logoMarkLight : AssetPaths.logoMark,
    };

    final Widget mark = SvgPicture.asset(
      asset,
      height: height,
      width: height,
    );

    if (style != BrandLogoStyle.lockup) {
      return mark;
    }

    final Color nameColor = Theme.of(context).colorScheme.onSurface;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        const SizedBox(width: 10),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: nameColor,
                    fontWeight: FontWeight.w800,
                    height: 1.05,
                  ),
                  children: const [
                    TextSpan(text: 'Product'),
                    TextSpan(
                      text: 'Lens',
                      style: TextStyle(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
              if (showTagline)
                Text(
                  AppConstants.tagline,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
