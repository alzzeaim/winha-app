import 'package:flutter/material.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/theme/winha_tokens.dart';
import '../../data/sample_data.dart';
import '../../shared/widgets/winha_components.dart';

class AddOfferPreviewScreen extends StatefulWidget {
  const AddOfferPreviewScreen({super.key});

  @override
  State<AddOfferPreviewScreen> createState() => _AddOfferPreviewScreenState();
}

class _AddOfferPreviewScreenState extends State<AddOfferPreviewScreen> {
  final _titleController = TextEditingController(
    text: 'قهوة اليوم + حلوى مختارة',
  );
  final _descController = TextEditingController(
    text: 'عرض معاينة محلي لتجربة حقول نشر العرض في واجهة التاجر.',
  );
  final _termsController = TextEditingController(
    text: 'يسري العرض داخل الفرع ولا يُدمج مع عروض أخرى.',
  );
  final _beforePriceController = TextEditingController(text: '45');
  final _afterPriceController = TextEditingController(text: '29');
  final _discountPercentController = TextEditingController(text: '35');
  final _linkController = TextEditingController(
    text: 'https://example.winha.demo/preview-offer',
  );

  String _categoryId = 'food';
  String _pricingMode = 'before_after';
  String _selectedImage = 'assets/images/offer_cafe.jpg';
  bool _isFeatured = true;
  DateTime _startDate = DateTime(2026, 12, 10);
  TimeOfDay _startTime = const TimeOfDay(hour: 9, minute: 0);
  DateTime _endDate = DateTime(2026, 12, 25);
  TimeOfDay _endTime = const TimeOfDay(hour: 23, minute: 0);

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _termsController.dispose();
    _beforePriceController.dispose();
    _afterPriceController.dispose();
    _discountPercentController.dispose();
    _linkController.dispose();
    super.dispose();
  }

  String _formatDateTime(DateTime d, TimeOfDay t) {
    final hh = t.hour.toString().padLeft(2, '0');
    final mm = t.minute.toString().padLeft(2, '0');
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')} $hh:$mm';
  }

  Future<void> _pickDateTime({required bool isStart}) async {
    final initialDate = isStart ? _startDate : _endDate;
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2026),
      lastDate: DateTime(2028),
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: isStart ? _startTime : _endTime,
    );
    if (pickedTime == null) return;

    setState(() {
      if (isStart) {
        _startDate = pickedDate;
        _startTime = pickedTime;
      } else {
        _endDate = pickedDate;
        _endTime = pickedTime;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.t('إضافة عرض جديد', 'Add New Offer')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(WinhaSpacing.md),
        children: [
          const PreviewModeBanner(),
          const SizedBox(height: WinhaSpacing.md),

          // Live preview card reflecting local field input
          Text(
            s.t('معاينة فورية للعرض', 'Live Local Preview'),
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: WinhaSpacing.xs),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(WinhaSpacing.sm),
              child: Row(
                children: [
                  WinhaOfferImage(
                    assetPath: _selectedImage,
                    width: 88,
                    height: 88,
                  ),
                  const SizedBox(width: WinhaSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                _titleController.text.isEmpty
                                    ? s.t('عنوان العرض', 'Offer Title')
                                    : _titleController.text,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                            if (_isFeatured)
                              WinhaStatusBadge(
                                label: s.t('عرض مميز', 'Featured'),
                                tone: WinhaBadgeTone.warning,
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _descController.text,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _pricingMode == 'before_after'
                              ? '${_afterPriceController.text} ر.س (${s.t('بدلاً من', 'was')} ${_beforePriceController.text} ر.س)'
                              : '${s.t('خصم', 'OFF')} ${_discountPercentController.text}%',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.primary,
                            fontSize: 12.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${_formatDateTime(_startDate, _startTime)} → ${_formatDateTime(_endDate, _endTime)}',
                          style: theme.textTheme.labelSmall,
                        ),
                      ],
                    ),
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
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _titleController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: s.t('عنوان العرض', 'Offer Title'),
                    ),
                  ),
                  const SizedBox(height: WinhaSpacing.sm),
                  TextField(
                    controller: _descController,
                    maxLines: 3,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: s.t('الوصف (اختياري)', 'Description (optional)'),
                    ),
                  ),
                  const SizedBox(height: WinhaSpacing.sm),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedImage,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: s.t('صورة العرض (معاينة)', 'Offer Image (Preview)'),
                    ),
                    items: [
                      DropdownMenuItem(
                        value: 'assets/images/offer_cafe.jpg',
                        child: Text(s.t('صورة مقهى', 'Cafe Photo')),
                      ),
                      DropdownMenuItem(
                        value: 'assets/images/offer_dining.jpg',
                        child: Text(s.t('صورة مطعم', 'Dining Photo')),
                      ),
                      DropdownMenuItem(
                        value: 'assets/images/riyadh_skyline.jpg',
                        child: Text(s.t('صورة أفق الرياض', 'Riyadh Skyline')),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _selectedImage = v);
                    },
                  ),
                  const SizedBox(height: WinhaSpacing.sm),
                  DropdownButtonFormField<String>(
                    initialValue: _categoryId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: s.t('التصنيف', 'Category'),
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
                      if (v != null) setState(() => _categoryId = v);
                    },
                  ),
                  const SizedBox(height: WinhaSpacing.sm),

                  SegmentedButton<String>(
                    segments: [
                      ButtonSegment(
                        value: 'before_after',
                        label: Text(s.t('سعر قبل وبعد', 'Before & After')),
                      ),
                      ButtonSegment(
                        value: 'discount_only',
                        label: Text(s.t('نسبة خصم فقط', 'Discount %')),
                      ),
                    ],
                    selected: {_pricingMode},
                    onSelectionChanged: (set) =>
                        setState(() => _pricingMode = set.first),
                  ),
                  const SizedBox(height: WinhaSpacing.sm),

                  if (_pricingMode == 'before_after')
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _beforePriceController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            decoration: InputDecoration(
                              labelText: s.t('السعر قبل (ر.س)', 'Before (SAR)'),
                            ),
                          ),
                        ),
                        const SizedBox(width: WinhaSpacing.xs),
                        Expanded(
                          child: TextField(
                            controller: _afterPriceController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            decoration: InputDecoration(
                              labelText: s.t('السعر بعد (ر.س)', 'After (SAR)'),
                            ),
                          ),
                        ),
                      ],
                    )
                  else
                    TextField(
                      controller: _discountPercentController,
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        labelText: s.t('نسبة الخصم %', 'Discount %'),
                      ),
                    ),
                  const SizedBox(height: WinhaSpacing.sm),

                  TextField(
                    controller: _termsController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: s.t('شروط العرض (اختياري)', 'Offer Terms (optional)'),
                    ),
                  ),
                  const SizedBox(height: WinhaSpacing.sm),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _pickDateTime(isStart: true),
                          icon: const Icon(Icons.calendar_today_outlined, size: 16),
                          label: Text(
                            '${s.t('البداية', 'Start')}\n${_formatDateTime(_startDate, _startTime)}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 11.5),
                          ),
                        ),
                      ),
                      const SizedBox(width: WinhaSpacing.xs),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _pickDateTime(isStart: false),
                          icon: const Icon(Icons.event_outlined, size: 16),
                          label: Text(
                            '${s.t('النهاية', 'End')}\n${_formatDateTime(_endDate, _endTime)}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 11.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: WinhaSpacing.xs),

                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(s.t('عرض مميز', 'Featured Offer')),
                    subtitle: Text(
                      s.t(
                        'يظهر في قسم العروض المميزة ضمن الباقة المتاحة',
                        'Highlighted in featured slots under your plan limit',
                      ),
                    ),
                    value: _isFeatured,
                    onChanged: (v) => setState(() => _isFeatured = v),
                  ),
                  const SizedBox(height: WinhaSpacing.xs),

                  TextField(
                    controller: _linkController,
                    textDirection: TextDirection.ltr,
                    decoration: InputDecoration(
                      labelText: s.t('رابط العرض (عند التوفر)', 'Offer Link (when available)'),
                      prefixIcon: const Icon(Icons.link),
                    ),
                  ),
                  const SizedBox(height: WinhaSpacing.md),

                  FilledButton.icon(
                    key: const Key('publish_offer_preview_btn'),
                    onPressed: () => showWinhaPreviewDialog(
                      context,
                      actionLabel: s.t('نشر العرض', 'Publish'),
                    ),
                    icon: const Icon(Icons.publish_outlined),
                    label: Text(s.t('نشر', 'Publish')),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
