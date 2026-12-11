import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/auth/auth_controller.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/theme/winha_tokens.dart';
import '../../data/sample_data.dart';
import '../../shared/widgets/winha_components.dart';
import 'widgets/store_plans_view.dart';

class MerchantShell extends StatefulWidget {
  const MerchantShell({
    super.key,
    required this.authController,
    required this.preferences,
  });

  final AuthController authController;
  final AppPreferencesController preferences;

  @override
  State<MerchantShell> createState() => _MerchantShellState();
}

class _MerchantShellState extends State<MerchantShell> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final store = WinhaSampleData.stores.first;

    final pages = [
      _MerchantHomeTab(
        store: store,
        onOpenOffers: () => setState(() => _tabIndex = 1),
        onOpenPlans: () => setState(() => _tabIndex = 2),
      ),
      _MerchantOffersTab(store: store),
      const StoreAndPlansPreviewContent(isOnboardingFlow: false),
      _MerchantStoreMetricsTab(
        store: store,
        authController: widget.authController,
        preferences: widget.preferences,
      ),
    ];

    return Scaffold(
      body: SafeArea(child: pages[_tabIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (index) {
          if (!widget.authController.validateActiveSession()) return;
          setState(() => _tabIndex = index);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            selectedIcon: const Icon(Icons.dashboard),
            label: s.navMerchantHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.local_offer_outlined),
            selectedIcon: const Icon(Icons.local_offer),
            label: s.navMerchantOffers,
          ),
          NavigationDestination(
            icon: const Icon(Icons.workspace_premium_outlined),
            selectedIcon: const Icon(Icons.workspace_premium),
            label: s.navMerchantPlans,
          ),
          NavigationDestination(
            icon: const Icon(Icons.storefront_outlined),
            selectedIcon: const Icon(Icons.storefront),
            label: s.navMerchantStore,
          ),
        ],
      ),
    );
  }
}

class _MerchantHomeTab extends StatelessWidget {
  const _MerchantHomeTab({
    required this.store,
    required this.onOpenOffers,
    required this.onOpenPlans,
  });

  final WinhaStore store;
  final VoidCallback onOpenOffers;
  final VoidCallback onOpenPlans;

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(WinhaSpacing.md),
      children: [
        const PreviewModeBanner(compact: true),
        const SizedBox(height: WinhaSpacing.sm),

        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.t('لوحة التاجر', 'Merchant Hub'),
                    style: theme.textTheme.headlineMedium,
                  ),
                  Text(
                    store.name(s),
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            FilledButton.icon(
              key: const Key('merchant_home_add_offer_btn'),
              onPressed: () => context.push('/merchant/add-offer'),
              icon: const Icon(Icons.add),
              label: Text(s.t('إضافة عرض', 'Add Offer')),
            ),
          ],
        ),
        const SizedBox(height: WinhaSpacing.md),

        // Store summary + approval & subscription status
        Card(
          child: Padding(
            padding: const EdgeInsets.all(WinhaSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: theme.colorScheme.onPrimary,
                      child: const Icon(Icons.storefront),
                    ),
                    const SizedBox(width: WinhaSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(store.name(s), style: theme.textTheme.titleMedium),
                          Text(store.location(s), style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: WinhaSpacing.sm),
                Wrap(
                  spacing: WinhaSpacing.xs,
                  runSpacing: WinhaSpacing.xs,
                  children: [
                    WinhaStatusBadge(
                      label: s.t(
                        'الاعتماد: ${store.approvalStatusAr}',
                        'Approval: ${store.approvalStatusEn}',
                      ),
                      tone: WinhaBadgeTone.success,
                    ),
                    WinhaStatusBadge(
                      label: s.t(
                        'الاشتراك: ${store.subscriptionStatusAr}',
                        'Subscription: ${store.subscriptionStatusEn}',
                      ),
                      tone: WinhaBadgeTone.info,
                    ),
                    WinhaStatusBadge(
                      label: s.t(
                        'متبقي ${store.daysRemaining} يوماً',
                        '${store.daysRemaining} days left',
                      ),
                      tone: WinhaBadgeTone.warning,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: WinhaSpacing.md),

        // Sample metrics grid
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: WinhaSpacing.xs,
          crossAxisSpacing: WinhaSpacing.xs,
          childAspectRatio: 1.55,
          children: [
            _MetricTile(
              icon: Icons.visibility_outlined,
              label: s.t('المشاهدات (ثابتة)', 'Static Views'),
              value: '${store.staticViews}',
            ),
            _MetricTile(
              icon: Icons.ads_click_outlined,
              label: s.t('النقرات (ثابتة)', 'Static Clicks'),
              value: '${store.staticClicks}',
            ),
            _MetricTile(
              icon: Icons.local_offer_outlined,
              label: s.t('العروض النشطة', 'Active Offers'),
              value: '4 / 15',
            ),
            _MetricTile(
              icon: Icons.star_outline,
              label: s.t('العروض المميزة', 'Featured Left'),
              value: '2 / 4',
            ),
          ],
        ),
        const SizedBox(height: WinhaSpacing.md),

        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onOpenOffers,
                icon: const Icon(Icons.list_alt_outlined),
                label: Text(s.t('إدارة عروضي', 'My Offers')),
              ),
            ),
            const SizedBox(width: WinhaSpacing.xs),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onOpenPlans,
                icon: const Icon(Icons.workspace_premium_outlined),
                label: Text(s.t('الباقات والمتجر', 'Store & Plans')),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(WinhaSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: theme.colorScheme.primary, size: 22),
            Text(value, style: theme.textTheme.headlineMedium),
            Text(label, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class _MerchantOffersTab extends StatefulWidget {
  const _MerchantOffersTab({required this.store});

  final WinhaStore store;

  @override
  State<_MerchantOffersTab> createState() => _MerchantOffersTabState();
}

class _MerchantOffersTabState extends State<_MerchantOffersTab> {
  OfferStatus _selectedStatus = OfferStatus.active;

  (String, WinhaBadgeTone) _statusInfo(WinhaStrings s, OfferStatus status) {
    return switch (status) {
      OfferStatus.draft => (s.t('مسودة', 'Draft'), WinhaBadgeTone.neutral),
      OfferStatus.scheduled => (s.t('مجدول', 'Scheduled'), WinhaBadgeTone.info),
      OfferStatus.active => (s.t('نشط', 'Active'), WinhaBadgeTone.success),
      OfferStatus.expired => (s.t('منتهي', 'Expired'), WinhaBadgeTone.error),
    };
  }

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);
    final filtered = WinhaSampleData.offers
        .where((o) => o.status == _selectedStatus)
        .toList();

    return ListView(
      padding: const EdgeInsets.all(WinhaSpacing.md),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                s.t('عروضي', 'My Offers'),
                style: theme.textTheme.headlineMedium,
              ),
            ),
            FilledButton.icon(
              onPressed: () => context.push('/merchant/add-offer'),
              icon: const Icon(Icons.add),
              label: Text(s.t('عرض جديد', 'New Offer')),
            ),
          ],
        ),
        const SizedBox(height: WinhaSpacing.sm),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: OfferStatus.values.map((status) {
              final (label, _) = _statusInfo(s, status);
              return Padding(
                padding: const EdgeInsetsDirectional.only(end: WinhaSpacing.xs),
                child: ChoiceChip(
                  label: Text(label),
                  selected: _selectedStatus == status,
                  onSelected: (_) => setState(() => _selectedStatus = status),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: WinhaSpacing.md),

        ...filtered.map((offer) {
          final (statusLabel, tone) = _statusInfo(s, offer.status);
          return Padding(
            padding: const EdgeInsets.only(bottom: WinhaSpacing.sm),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(WinhaSpacing.sm),
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      onTap: () => showWinhaPreviewDialog(
                        context,
                        actionLabel: offer.title(s),
                      ),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(WinhaRadii.sm),
                        child: Image.asset(
                          offer.imageAsset,
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(offer.title(s)),
                      subtitle: Text('${offer.priceText(s)} • ${offer.period(s)}'),
                      trailing: WinhaStatusBadge(label: statusLabel, tone: tone),
                    ),
                    const Divider(height: WinhaSpacing.sm),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton.icon(
                          onPressed: () => context.push('/merchant/add-offer'),
                          icon: const Icon(Icons.edit_outlined, size: 17),
                          label: Text(s.t('تعديل', 'Edit')),
                        ),
                        const SizedBox(width: 6),
                        TextButton.icon(
                          onPressed: () => showWinhaPreviewDialog(
                            context,
                            actionLabel: offer.status == OfferStatus.active
                                ? s.t('إيقاف العرض', 'Pause Offer')
                                : s.t('إعادة تفعيل العرض', 'Activate Offer'),
                          ),
                          icon: Icon(
                            offer.status == OfferStatus.active
                                ? Icons.pause_circle_outline
                                : Icons.play_circle_outline,
                            size: 17,
                          ),
                          label: Text(
                            offer.status == OfferStatus.active
                                ? s.t('إيقاف', 'Pause')
                                : s.t('تفعيل', 'Activate'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _MerchantStoreMetricsTab extends StatelessWidget {
  const _MerchantStoreMetricsTab({
    required this.store,
    required this.authController,
    required this.preferences,
  });

  final WinhaStore store;
  final AuthController authController;
  final AppPreferencesController preferences;

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);
    final plan = WinhaSampleData.plans.firstWhere(
      (p) => p.id == store.subscriptionPlanId,
      orElse: () => WinhaSampleData.plans[1],
    );

    return ListView(
      padding: const EdgeInsets.all(WinhaSpacing.md),
      children: [
        Text(
          s.t('المتجر والاشتراك والمؤشرات', 'Store, Subscription & Metrics'),
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: WinhaSpacing.md),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(WinhaSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(store.name(s), style: theme.textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(store.location(s), style: theme.textTheme.bodyMedium),
                const SizedBox(height: 4),
                Text(store.websiteUrl, style: theme.textTheme.bodyMedium),
                const Divider(height: WinhaSpacing.lg),
                Text(
                  s.t(
                    'الباقة الحالية: ${plan.nameAr} (SAR ${plan.monthlyPriceSar}/شهر)',
                    'Current Plan: ${plan.nameEn} (SAR ${plan.monthlyPriceSar}/mo)',
                  ),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: WinhaSpacing.xs),
                Text(
                  s.t(
                    'الرصيد المتبقي: 11 عرضاً نشطاً • عرضان مميزان',
                    'Remaining allowance: 11 active offers • 2 featured offers',
                  ),
                ),
                const SizedBox(height: WinhaSpacing.sm),
                LinearProgressIndicator(
                  value: 4 / plan.activeOfferLimit,
                  borderRadius: BorderRadius.circular(WinhaRadii.pill),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: WinhaSpacing.md),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(WinhaSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.t('إحصائيات الأداء (ثابتة للمعاينة)', 'Performance Metrics (Static Preview)'),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: WinhaSpacing.sm),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.visibility_outlined),
                  title: Text(s.t('إجمالي المشاهدات', 'Total Views')),
                  trailing: Text(
                    '${store.staticViews}',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.touch_app_outlined),
                  title: Text(s.t('إجمالي النقرات', 'Total Clicks')),
                  trailing: Text(
                    '${store.staticClicks}',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: WinhaSpacing.md),

        Card(
          child: Column(
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.language),
                title: Text(s.t('اللغة الإنجليزية (LTR)', 'Arabic Language (RTL)')),
                value: !preferences.isArabic,
                onChanged: (_) => preferences.toggleLocale(),
              ),
              const Divider(height: 1),
              SwitchListTile(
                secondary: const Icon(Icons.dark_mode_outlined),
                title: Text(s.t('الوضع الداكن', 'Dark Appearance')),
                value: preferences.isDark,
                onChanged: (_) => preferences.toggleThemeMode(),
              ),
            ],
          ),
        ),
        const SizedBox(height: WinhaSpacing.md),

        OutlinedButton.icon(
          onPressed: authController.expireSessionForCheck,
          icon: const Icon(Icons.timer_off_outlined),
          label: Text(s.simulateSessionExpiry),
        ),
        const SizedBox(height: WinhaSpacing.xs),
        FilledButton.tonalIcon(
          key: const Key('merchant_sign_out_btn'),
          onPressed: authController.signOut,
          icon: const Icon(Icons.logout),
          label: Text(s.signOut),
        ),
      ],
    );
  }
}
