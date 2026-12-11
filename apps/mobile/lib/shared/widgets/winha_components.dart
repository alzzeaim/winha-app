import 'package:flutter/material.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/theme/winha_tokens.dart';
import '../../data/sample_data.dart';

/// Shows the required non-operational preview modal whenever users trigger
/// preview-only actions (Publish, Submit Report, Visit Store, etc.).
Future<void> showWinhaPreviewDialog(
  BuildContext context, {
  String? actionLabel,
}) {
  final s = WinhaStrings.of(context);
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Row(
        children: [
          Icon(
            Icons.visibility_outlined,
            color: Theme.of(ctx).colorScheme.primary,
          ),
          const SizedBox(width: WinhaSpacing.xs),
          Expanded(
            child: Text(
              actionLabel != null
                  ? '${s.previewActionTitle}: $actionLabel'
                  : s.previewActionTitle,
            ),
          ),
        ],
      ),
      content: Text(s.previewActionBody),
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Text(s.close),
        ),
      ],
    ),
  );
}

class PreviewModeBanner extends StatelessWidget {
  const PreviewModeBanner({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark
        ? WinhaColors.primaryOlive
        : WinhaColors.sandAccent.withValues(alpha: 0.32);
    final fg = isDark ? WinhaColors.sandAccent : WinhaColors.primaryOlive;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: WinhaSpacing.sm,
        vertical: compact ? 6 : 10,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(WinhaRadii.md),
        border: Border.all(
          color: WinhaColors.sandAccent.withValues(alpha: 0.65),
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.science_outlined, size: 18, color: fg),
          const SizedBox(width: WinhaSpacing.xs),
          Expanded(
            child: Text(
              compact ? s.previewModeLabel : s.previewModeBanner,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w600,
                    fontSize: compact ? 12 : 12.5,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class WinhaStatusBadge extends StatelessWidget {
  const WinhaStatusBadge({
    super.key,
    required this.label,
    required this.tone,
  });

  final String label;
  final WinhaBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color fg = switch (tone) {
      WinhaBadgeTone.success =>
        isDark ? WinhaColors.successDark : WinhaColors.successLight,
      WinhaBadgeTone.warning =>
        isDark ? WinhaColors.warningDark : WinhaColors.warningLight,
      WinhaBadgeTone.error =>
        isDark ? WinhaColors.errorDark : WinhaColors.errorLight,
      WinhaBadgeTone.info =>
        isDark ? WinhaColors.infoDark : WinhaColors.infoLight,
      WinhaBadgeTone.neutral =>
        isDark ? WinhaColors.sandAccent : WinhaColors.primaryOlive,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: fg.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(WinhaRadii.pill),
        border: Border.all(color: fg.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: WinhaTheme.fontFamily,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }
}

enum WinhaBadgeTone { success, warning, error, info, neutral }

class WinhaOfferImage extends StatelessWidget {
  const WinhaOfferImage({
    super.key,
    required this.assetPath,
    this.height = 140,
    this.width = double.infinity,
    this.borderRadius = WinhaRadii.md,
  });

  final String assetPath;
  final double height;
  final double width;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(
        assetPath,
        height: height,
        width: width,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          height: height,
          width: width,
          color: WinhaColors.primaryOlive.withValues(alpha: 0.2),
          alignment: Alignment.center,
          child: Icon(
            Icons.local_offer_outlined,
            size: 32,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }
}

class WinhaOfferCard extends StatelessWidget {
  const WinhaOfferCard({
    super.key,
    required this.offer,
    required this.onTap,
    this.compact = false,
    this.showDistance = false,
    this.isGrid = false,
  });

  final WinhaOffer offer;
  final VoidCallback onTap;
  final bool compact;
  final bool showDistance;
  final bool isGrid;

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final store = WinhaSampleData.storeById(offer.storeId);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final oldPriceColor = isDark
        ? WinhaColors.errorDark.withValues(alpha: 0.9)
        : WinhaColors.errorLight.withValues(alpha: 0.85);

    final imageHeight = isGrid ? 96.0 : (compact ? 112.0 : 148.0);
    final cardPadding = isGrid ? 10.0 : WinhaSpacing.sm;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(cardPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  WinhaOfferImage(
                    assetPath: offer.imageAsset,
                    height: imageHeight,
                  ),
                  PositionedDirectional(
                    top: 6,
                    start: 6,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isGrid ? 8 : 12,
                        vertical: isGrid ? 3 : 6,
                      ),
                      decoration: BoxDecoration(
                        color: WinhaColors.primaryOlive,
                        borderRadius: BorderRadius.circular(WinhaRadii.pill),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.22),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        offer.discountLabel(s),
                        style: TextStyle(
                          fontFamily: WinhaTheme.fontFamily,
                          fontSize: isGrid ? 12 : 14,
                          fontWeight: FontWeight.w800,
                          color: WinhaColors.lightCardSurface,
                        ),
                      ),
                    ),
                  ),
                  if (offer.isFeatured)
                    PositionedDirectional(
                      top: 6,
                      end: 6,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isGrid ? 7 : 9,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: WinhaColors.sandAccent,
                          borderRadius: BorderRadius.circular(WinhaRadii.pill),
                        ),
                        child: Text(
                          s.t('مميز', 'Featured'),
                          style: TextStyle(
                            fontFamily: WinhaTheme.fontFamily,
                            fontSize: isGrid ? 10 : 11,
                            fontWeight: FontWeight.w700,
                            color: WinhaColors.deepOliveDark,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(height: isGrid ? 8 : WinhaSpacing.sm),

              // Product / Offer title
              Text(
                offer.title(s),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontSize: isGrid ? 13.5 : 16,
                ),
              ),
              const SizedBox(height: 2),

              // Store name + optional distance for Nearby section
              Row(
                children: [
                  Icon(
                    Icons.storefront_outlined,
                    size: isGrid ? 12.5 : 14,
                    color: theme.textTheme.bodyMedium?.color,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      store.name(s),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: isGrid ? 11.5 : 13,
                      ),
                    ),
                  ),
                  if (showDistance) ...[
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(WinhaRadii.pill),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.near_me_outlined,
                            size: 11,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            offer.distance(s),
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontSize: 10,
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
              SizedBox(height: isGrid ? 6 : WinhaSpacing.xs),

              // Current price + Struck-through original price in distinct color
              Row(
                children: [
                  Flexible(
                    child: Text(
                      offer.priceText(s),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: isGrid ? 14 : 16,
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      offer.originalPriceText(s),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: isGrid ? 11.5 : 13,
                        color: oldPriceColor,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: oldPriceColor,
                        decorationThickness: 2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 3),

              // Full expiry date & time
              Row(
                children: [
                  Icon(
                    Icons.schedule,
                    size: isGrid ? 12 : 14,
                    color: theme.textTheme.bodyMedium?.color,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      offer.period(s),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontSize: isGrid ? 10 : 11,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
