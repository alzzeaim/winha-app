import 'package:flutter/material.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/winha_tokens.dart';
import '../../../data/sample_data.dart';
import '../../../shared/widgets/winha_components.dart';

/// Shared preview view for viewing Merchant subscription plans (SAR 150/250/500)
/// and submitting a store registration / join request.
class StoreAndPlansPreviewContent extends StatefulWidget {
  const StoreAndPlansPreviewContent({
    super.key,
    this.isOnboardingFlow = false,
  });

  final bool isOnboardingFlow;

  @override
  State<StoreAndPlansPreviewContent> createState() =>
      _StoreAndPlansPreviewContentState();
}

class _StoreAndPlansPreviewContentState
    extends State<StoreAndPlansPreviewContent> {
  bool _annualBilling = false;
  String _selectedPlanId = 'growth';
  String _selectedLogoPreset = 'roastery';
  String _selectedStoreCategory = 'food';
  bool _sharePhonePublicly = true;
  bool _shareLinkPublicly = true;

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);
    final selectedPlan = WinhaSampleData.plans.firstWhere(
      (p) => p.id == _selectedPlanId,
      orElse: () => WinhaSampleData.plans[1],
    );

    return ListView(
      padding: const EdgeInsets.all(WinhaSpacing.md),
      children: [
        Text(
          widget.isOnboardingFlow
              ? s.t(
                  'باقات التجار وطلب الانضمام',
                  'Merchant Plans & Join Request',
                )
              : s.t('إضافة متجر وخطط الاشتراك', 'Add Store & Subscription Plans'),
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: WinhaSpacing.xs),
        const PreviewModeBanner(compact: true),
        const SizedBox(height: WinhaSpacing.md),

        // Monthly vs Annual Plan Comparison (SAR 150, 250, 500)
        Row(
          children: [
            Expanded(
              child: Text(
                s.t('باقات الاشتراك', 'Subscription Plans'),
                style: theme.textTheme.titleLarge,
              ),
            ),
            SegmentedButton<bool>(
              segments: [
                ButtonSegment(value: false, label: Text(s.t('شهري', 'Monthly'))),
                ButtonSegment(value: true, label: Text(s.t('سنوي', 'Annual'))),
              ],
              selected: {_annualBilling},
              onSelectionChanged: (set) =>
                  setState(() => _annualBilling = set.first),
            ),
          ],
        ),
        const SizedBox(height: WinhaSpacing.sm),

        ...WinhaSampleData.plans.map((plan) {
          final isSelected = plan.id == _selectedPlanId;
          final price =
              _annualBilling ? plan.annualPriceSar : plan.monthlyPriceSar;
          final periodLabel = _annualBilling
              ? s.t('ر.س / سنة', 'SAR / year')
              : s.t('ر.س / شهر', 'SAR / month');

          return Padding(
            padding: const EdgeInsets.only(bottom: WinhaSpacing.sm),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(WinhaRadii.lg),
                side: BorderSide(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.outline,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(WinhaRadii.lg),
                onTap: () => setState(() => _selectedPlanId = plan.id),
                child: Padding(
                  padding: const EdgeInsets.all(WinhaSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              s.t(plan.nameAr, plan.nameEn),
                              style: theme.textTheme.titleLarge,
                            ),
                          ),
                          if (plan.isRecommended)
                            WinhaStatusBadge(
                              label: s.t('الأكثر طلباً', 'Popular'),
                              tone: WinhaBadgeTone.warning,
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'SAR ${plan.monthlyPriceSar} • $price $periodLabel',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: WinhaSpacing.xs),
                      Wrap(
                        spacing: WinhaSpacing.xs,
                        runSpacing: WinhaSpacing.xs,
                        children: [
                          WinhaStatusBadge(
                            label: s.t(
                              'حد العروض النشطة: ${plan.activeOfferLimit}',
                              'Active offers limit: ${plan.activeOfferLimit}',
                            ),
                            tone: WinhaBadgeTone.info,
                          ),
                          WinhaStatusBadge(
                            label: s.t(
                              'حد العروض المميزة: ${plan.featuredOfferLimit}',
                              'Featured limit: ${plan.featuredOfferLimit}',
                            ),
                            tone: WinhaBadgeTone.neutral,
                          ),
                        ],
                      ),
                      const SizedBox(height: WinhaSpacing.sm),
                      ...(s.isArabic ? plan.benefitsAr : plan.benefitsEn).map(
                        (benefit) => Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            children: [
                              Icon(
                                Icons.check_circle_outline,
                                size: 16,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(width: 6),
                              Expanded(child: Text(benefit)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: WinhaSpacing.xs),
                      SizedBox(
                        width: double.infinity,
                        child: isSelected
                            ? FilledButton.tonal(
                                onPressed: () => showWinhaPreviewDialog(
                                  context,
                                  actionLabel: s.t(plan.nameAr, plan.nameEn),
                                ),
                                child: Text(
                                  s.t('الباقة المختارة للمعاينة', 'Selected for Preview'),
                                ),
                              )
                            : OutlinedButton(
                                onPressed: () =>
                                    setState(() => _selectedPlanId = plan.id),
                                child: Text(
                                  s.t('اختيار هذه الباقة', 'Select Plan'),
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),

        const SizedBox(height: WinhaSpacing.md),

        // Store / Join Request visual form
        Card(
          child: Padding(
            padding: const EdgeInsets.all(WinhaSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.isOnboardingFlow
                      ? s.t(
                          'طلب انضمام تاجر جديد (معاينة)',
                          'New Merchant Join Request (Preview)',
                        )
                      : s.t('بيانات المتجر (معاينة)', 'Store Information (Preview)'),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  s.t(
                    'الباقة المحددة: ${selectedPlan.nameAr} (${selectedPlan.monthlyPriceSar} ر.س/شهر)',
                    'Selected plan: ${selectedPlan.nameEn} (SAR ${selectedPlan.monthlyPriceSar}/mo)',
                  ),
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: WinhaSpacing.sm),
                TextFormField(
                  initialValue: widget.isOnboardingFlow
                      ? ''
                      : s.t('محمصة نجد المختصة', 'Najd Specialty Roastery'),
                  decoration: InputDecoration(
                    labelText: s.t('اسم المتجر', 'Store Name'),
                    hintText: s.t('مثال: مقهى الواحة', 'e.g. Oasis Coffee'),
                    prefixIcon: const Icon(Icons.storefront_outlined),
                  ),
                ),
                const SizedBox(height: WinhaSpacing.sm),
                DropdownButtonFormField<String>(
                  initialValue: _selectedStoreCategory,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: s.t('تصنيف المتجر', 'Store Category'),
                    prefixIcon: const Icon(Icons.category_outlined),
                  ),
                  items: WinhaSampleData.categories
                      .map(
                        (c) => DropdownMenuItem(
                          value: c.id,
                          child: Text(c.label(s)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedStoreCategory = v);
                  },
                ),
                const SizedBox(height: WinhaSpacing.sm),
                DropdownButtonFormField<String>(
                  initialValue: _selectedLogoPreset,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: s.t('شعار المتجر (معاينة)', 'Store Logo (Preview)'),
                    prefixIcon: const Icon(Icons.image_outlined),
                  ),
                  items: [
                    DropdownMenuItem(
                      value: 'roastery',
                      child: Text(s.t('شعار المقهى / المحمصة', 'Roastery Emblem')),
                    ),
                    DropdownMenuItem(
                      value: 'dining',
                      child: Text(s.t('شعار المطعم', 'Dining Emblem')),
                    ),
                    DropdownMenuItem(
                      value: 'boutique',
                      child: Text(s.t('شعار المتجر', 'Retail Emblem')),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedLogoPreset = v);
                  },
                ),
                const SizedBox(height: WinhaSpacing.sm),
                TextFormField(
                  initialValue: widget.isOnboardingFlow
                      ? ''
                      : s.t('حي العليا، الرياض', 'Al Olaya, Riyadh'),
                  decoration: InputDecoration(
                    labelText: s.t('الموقع / الحي والمدينة', 'Location / District & City'),
                    hintText: s.t('الرياض، حي العليا', 'Riyadh, Al Olaya'),
                    prefixIcon: const Icon(Icons.location_on_outlined),
                  ),
                ),
                const SizedBox(height: WinhaSpacing.sm),
                TextFormField(
                  initialValue: widget.isOnboardingFlow
                      ? ''
                      : 'https://example.winha.demo/najd-roastery',
                  textDirection: TextDirection.ltr,
                  decoration: InputDecoration(
                    labelText: s.t('رابط المتجر', 'Store Link'),
                    hintText: 'https://example.com/store',
                    prefixIcon: const Icon(Icons.link),
                  ),
                ),
                const SizedBox(height: WinhaSpacing.sm),
                TextFormField(
                  initialValue: widget.isOnboardingFlow ? '' : '+966 50 000 1101',
                  textDirection: TextDirection.ltr,
                  decoration: InputDecoration(
                    labelText: s.t('رقم التواصل أو البريد', 'Contact Phone or Email'),
                    hintText: '+966 50 000 0000',
                    prefixIcon: const Icon(Icons.phone_outlined),
                  ),
                ),
                const SizedBox(height: WinhaSpacing.xs),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(s.t('إتاحة رقم التواصل للعملاء', 'Show contact phone to customers')),
                  value: _sharePhonePublicly,
                  onChanged: (v) => setState(() => _sharePhonePublicly = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(s.t('إتاحة رابط المتجر للعملاء', 'Show store link to customers')),
                  value: _shareLinkPublicly,
                  onChanged: (v) => setState(() => _shareLinkPublicly = v),
                ),
                const SizedBox(height: WinhaSpacing.md),
                FilledButton(
                  key: const Key('submit_merchant_request_preview_btn'),
                  onPressed: () => showWinhaPreviewDialog(
                    context,
                    actionLabel: widget.isOnboardingFlow
                        ? s.t('إرسال طلب الانضمام', 'Submit Join Request')
                        : s.t('حفظ بيانات المتجر', 'Save Store'),
                  ),
                  child: Text(
                    widget.isOnboardingFlow
                        ? s.t('إرسال طلب انضمام التاجر', 'Submit Merchant Join Request')
                        : s.t('معاينة إرسال المتجر', 'Preview Submit Store'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
