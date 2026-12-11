import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/theme/winha_tokens.dart';
import '../../data/sample_data.dart';
import '../../shared/widgets/winha_components.dart';

class OfferDetailScreen extends StatefulWidget {
  const OfferDetailScreen({super.key, required this.offerId});

  final String offerId;

  @override
  State<OfferDetailScreen> createState() => _OfferDetailScreenState();
}

class _OfferDetailScreenState extends State<OfferDetailScreen> {
  bool _isFavoritePreview = false;

  @override
  void initState() {
    super.initState();
    final offer = WinhaSampleData.offers.firstWhere(
      (o) => o.id == widget.offerId,
      orElse: () => WinhaSampleData.offers.first,
    );
    _isFavoritePreview = offer.isSavedPreview;
  }

  void _openReportSheet(BuildContext context) {
    final s = WinhaStrings.of(context);
    final reasons = [
      s.t('العرض منتهي الصلاحية', 'Offer has expired'),
      s.t('السعر أو الخصم غير مطابق', 'Price or discount mismatch'),
      s.t('معلومات المتجر غير دقيقة', 'Inaccurate store details'),
      s.t('محتوى غير مناسب', 'Inappropriate content'),
    ];
    String selected = reasons.first;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: const EdgeInsets.fromLTRB(
            WinhaSpacing.lg,
            0,
            WinhaSpacing.lg,
            WinhaSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                s.t('الإبلاغ عن العرض', 'Report Offer'),
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: WinhaSpacing.xs),
              RadioGroup<String>(
                groupValue: selected,
                onChanged: (v) {
                  if (v != null) setSheetState(() => selected = v);
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: reasons
                      .map(
                        (r) => RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          value: r,
                          title: Text(r),
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(height: WinhaSpacing.sm),
              FilledButton(
                onPressed: () {
                  Navigator.of(ctx).pop();
                  showWinhaPreviewDialog(
                    context,
                    actionLabel: s.t('إرسال البلاغ', 'Submit Report'),
                  );
                },
                child: Text(s.t('إرسال البلاغ', 'Submit Report')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);
    final offer = WinhaSampleData.offers.firstWhere(
      (o) => o.id == widget.offerId,
      orElse: () => WinhaSampleData.offers.first,
    );
    final store = WinhaSampleData.storeById(offer.storeId);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.t('تفاصيل العرض', 'Offer Details')),
        actions: [
          IconButton(
            tooltip: s.t('المفضلة', 'Favorite'),
            onPressed: () {
              setState(() => _isFavoritePreview = !_isFavoritePreview);
              showWinhaPreviewDialog(
                context,
                actionLabel: s.t('تحديث المفضلة', 'Favorite Toggle'),
              );
            },
            icon: Icon(
              _isFavoritePreview ? Icons.favorite : Icons.favorite_outline,
              color: _isFavoritePreview ? Colors.redAccent : null,
            ),
          ),
          IconButton(
            tooltip: s.t('إبلاغ', 'Report'),
            onPressed: () => _openReportSheet(context),
            icon: const Icon(Icons.flag_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(WinhaSpacing.md),
        children: [
          WinhaOfferImage(
            assetPath: offer.imageAsset,
            height: 220,
            borderRadius: WinhaRadii.lg,
          ),
          const SizedBox(height: WinhaSpacing.md),

          Wrap(
            spacing: WinhaSpacing.xs,
            runSpacing: WinhaSpacing.xs,
            children: [
              WinhaStatusBadge(
                label: offer.discountLabel(s),
                tone: WinhaBadgeTone.neutral,
              ),
              if (offer.isFeatured)
                WinhaStatusBadge(
                  label: s.t('عرض مميز', 'Featured Offer'),
                  tone: WinhaBadgeTone.warning,
                ),
              WinhaStatusBadge(
                label: offer.period(s),
                tone: offer.status == OfferStatus.expired
                    ? WinhaBadgeTone.error
                    : WinhaBadgeTone.success,
              ),
            ],
          ),
          const SizedBox(height: WinhaSpacing.sm),

          Text(offer.title(s), style: theme.textTheme.headlineMedium),
          const SizedBox(height: WinhaSpacing.xs),
          Row(
            children: [
              Text(
                offer.priceText(s),
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                offer.originalPriceText(s),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.error,
                  decoration: TextDecoration.lineThrough,
                  decorationColor: theme.colorScheme.error,
                  decorationThickness: 2,
                ),
              ),
            ],
          ),
          const SizedBox(height: WinhaSpacing.sm),
          Text(offer.description(s), style: theme.textTheme.bodyLarge),
          const SizedBox(height: WinhaSpacing.md),

          // Dates & Offer Terms (matching وينها.pdf Section 1)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(WinhaSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 16,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${s.t('تاريخ البداية:', 'Start Date:')} ${offer.startDate(s)}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.event_available_outlined,
                        size: 16,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${s.t('تاريخ الانتهاء:', 'End Date:')} ${offer.period(s)}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: WinhaSpacing.lg),
                  Text(
                    s.t('شروط العرض', 'Offer Terms'),
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    offer.terms(s),
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: WinhaSpacing.md),

          // Store preview card
          Card(
            child: ListTile(
              onTap: () => context.push('/customer/store/${store.id}'),
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
                child: const Icon(Icons.storefront_outlined),
              ),
              title: Text(store.name(s)),
              subtitle: Text(store.location(s)),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: WinhaSpacing.lg),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _openReportSheet(context),
                  icon: const Icon(Icons.flag_outlined),
                  label: Text(s.t('إبلاغ', 'Report')),
                ),
              ),
              const SizedBox(width: WinhaSpacing.sm),
              Expanded(
                flex: 2,
                child: FilledButton.icon(
                  onPressed: () => showWinhaPreviewDialog(
                    context,
                    actionLabel: s.t('زيارة المتجر', 'Visit Store'),
                  ),
                  icon: const Icon(Icons.open_in_new),
                  label: Text(s.t('زيارة المتجر', 'Visit Store')),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class StoreDetailScreen extends StatelessWidget {
  const StoreDetailScreen({super.key, required this.storeId});

  final String storeId;

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);
    final store = WinhaSampleData.storeById(storeId);
    final storeOffers = WinhaSampleData.offers
        .where((o) => o.storeId == store.id)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(store.name(s))),
      body: ListView(
        padding: const EdgeInsets.all(WinhaSpacing.md),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(WinhaSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                        child: const Icon(Icons.storefront, size: 28),
                      ),
                      const SizedBox(width: WinhaSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(store.name(s), style: theme.textTheme.titleLarge),
                            Text(store.location(s), style: theme.textTheme.bodyMedium),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: WinhaSpacing.sm),
                  Text(
                    store.about(s),
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: WinhaSpacing.sm),
                  Wrap(
                    spacing: WinhaSpacing.xs,
                    runSpacing: WinhaSpacing.xs,
                    children: [
                      WinhaStatusBadge(
                        label: s.t(store.approvalStatusAr, store.approvalStatusEn),
                        tone: WinhaBadgeTone.success,
                      ),
                      WinhaStatusBadge(
                        label: WinhaSampleData.categoryById(store.categoryId).label(s),
                        tone: WinhaBadgeTone.info,
                      ),
                      if (store.showPhonePublicly)
                        WinhaStatusBadge(
                          label: store.contactPhone,
                          tone: WinhaBadgeTone.neutral,
                        ),
                    ],
                  ),
                  const SizedBox(height: WinhaSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => showWinhaPreviewDialog(
                        context,
                        actionLabel: s.t('زيارة المتجر', 'Visit Store'),
                      ),
                      icon: const Icon(Icons.open_in_new),
                      label: Text(s.t('زيارة رابط المتجر', 'Visit Store Link')),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: WinhaSpacing.lg),
          Text(
            s.t('عروض المتجر (${storeOffers.length})', 'Store Offers (${storeOffers.length})'),
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: WinhaSpacing.sm),
          ...storeOffers.map(
            (offer) => Padding(
              padding: const EdgeInsets.only(bottom: WinhaSpacing.sm),
              child: WinhaOfferCard(
                offer: offer,
                onTap: () => context.push('/customer/offer/${offer.id}'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
