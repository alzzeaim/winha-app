import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/auth/auth_controller.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/theme/winha_tokens.dart';
import '../../data/sample_data.dart';
import '../../shared/widgets/winha_components.dart';

void showCustomerNotificationsPreview(BuildContext context) {
  final s = WinhaStrings.of(context);
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => Padding(
      padding: const EdgeInsets.all(WinhaSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.t('الإشعارات (معاينة)', 'Notifications (Preview)'),
            style: Theme.of(ctx).textTheme.titleLarge,
          ),
          const SizedBox(height: WinhaSpacing.sm),
          ListTile(
            leading: const Icon(Icons.local_offer_outlined),
            title: Text(s.t('عرض جديد في حي العليا', 'New offer in Al Olaya')),
            subtitle: Text(
              s.t('خصم 30% في محمصة نجد المختصة', '30% off at Najd Roastery'),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.schedule_outlined),
            title: Text(s.t('تذكير بعرض محفوظ', 'Saved offer reminder')),
            subtitle: Text(
              s.t('ينتهي عرض وجبة العشاء قريباً', 'Dinner offer ends soon'),
            ),
          ),
        ],
      ),
    ),
  );
}

enum HomeOfferTypeFilter { all, featured, regular }

enum HomeDiscountFilter { all, upTo30, min20, min30 }

class CustomerShell extends StatefulWidget {
  const CustomerShell({
    super.key,
    required this.authController,
    required this.preferences,
    this.initialTab = 0,
  });

  final AuthController authController;
  final AppPreferencesController preferences;
  final int initialTab;

  @override
  State<CustomerShell> createState() => _CustomerShellState();
}

class _CustomerShellState extends State<CustomerShell> {
  late int _tabIndex = widget.initialTab;
  String _selectedCityKey = 'all';
  String? _activeCategoryFilter;
  final Set<String> _previewSavedOfferIds = {
    for (final offer in WinhaSampleData.offers)
      if (offer.isSavedPreview) offer.id,
  };

  void _openCategoriesWithFilter([String? categoryId]) {
    setState(() {
      _activeCategoryFilter = categoryId;
      _tabIndex = 1;
    });
  }

  void _handleBannerTap(WinhaBanner banner) {
    if (banner.targetOfferId != null) {
      context.push('/customer/offer/${banner.targetOfferId}');
      return;
    }
    if (banner.targetCityKey != null) {
      setState(() {
        _selectedCityKey = banner.targetCityKey!;
        _activeCategoryFilter = null;
        _tabIndex = 1;
      });
      return;
    }
    _openCategoriesWithFilter(banner.targetCategoryId);
  }

  void _togglePreviewFavorite(String offerId) {
    setState(() {
      if (_previewSavedOfferIds.contains(offerId)) {
        _previewSavedOfferIds.remove(offerId);
      } else {
        _previewSavedOfferIds.add(offerId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);

    final pages = [
      _CustomerHomeTab(
        selectedCityKey: _selectedCityKey,
        onCityChanged: (cityKey) => setState(() => _selectedCityKey = cityKey),
        onSelectCategory: _openCategoriesWithFilter,
        onTapBanner: _handleBannerTap,
      ),
      _CustomerCategoriesSearchTab(
        initialCategoryId: _activeCategoryFilter,
        selectedCityKey: _selectedCityKey,
      ),
      _CustomerFavoritesTab(
        savedOfferIds: _previewSavedOfferIds,
        onToggleFavorite: _togglePreviewFavorite,
      ),
      _CustomerAccountTab(
        authController: widget.authController,
        preferences: widget.preferences,
      ),
    ];

    return Scaffold(
      extendBody: true,
      body: SafeArea(bottom: false, child: pages[_tabIndex]),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            WinhaSpacing.md,
            0,
            WinhaSpacing.md,
            14,
          ),
          child: Container(
            key: const Key('floating_bottom_nav_bar'),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: theme.colorScheme.outline),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.14),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: NavigationBar(
                height: 64,
                backgroundColor: Colors.transparent,
                elevation: 0,
                selectedIndex: _tabIndex,
                onDestinationSelected: (index) {
                  if (!widget.authController.validateActiveSession()) return;
                  setState(() => _tabIndex = index);
                },
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.home_outlined),
                    selectedIcon: const Icon(Icons.home),
                    label: s.navHome,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.grid_view_outlined),
                    selectedIcon: const Icon(Icons.grid_view_rounded),
                    label: s.navCategories,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.favorite_outline),
                    selectedIcon: const Icon(Icons.favorite),
                    label: s.navFavorites,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.person_outline),
                    selectedIcon: const Icon(Icons.person),
                    label: s.navAccount,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CustomerHomeTab extends StatefulWidget {
  const _CustomerHomeTab({
    required this.selectedCityKey,
    required this.onCityChanged,
    required this.onSelectCategory,
    required this.onTapBanner,
  });

  final String selectedCityKey;
  final ValueChanged<String> onCityChanged;
  final ValueChanged<String?> onSelectCategory;
  final ValueChanged<WinhaBanner> onTapBanner;

  @override
  State<_CustomerHomeTab> createState() => _CustomerHomeTabState();
}

class _CustomerHomeTabState extends State<_CustomerHomeTab> {
  final PageController _bannerController = PageController(viewportFraction: 0.92);
  final TextEditingController _searchController = TextEditingController();
  int _bannerIndex = 0;

  HomeOfferTypeFilter _offerTypeFilter = HomeOfferTypeFilter.all;
  HomeDiscountFilter _discountFilter = HomeDiscountFilter.all;
  String? _categoryFilter;
  bool _onlyNearbyFilter = false;
  bool _isTwoColumnView = true;
  bool _locationEnabledPreview = true;

  @override
  void dispose() {
    _bannerController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  bool get _hasActiveFilters =>
      _offerTypeFilter != HomeOfferTypeFilter.all ||
      _discountFilter != HomeDiscountFilter.all ||
      _categoryFilter != null ||
      _onlyNearbyFilter;

  void _resetHomeFilters() {
    setState(() {
      _offerTypeFilter = HomeOfferTypeFilter.all;
      _discountFilter = HomeDiscountFilter.all;
      _categoryFilter = null;
      _onlyNearbyFilter = false;
      _searchController.clear();
    });
  }

  IconData _iconForCategory(String key) {
    return switch (key) {
      'clothing' => Icons.checkroom_outlined,
      'food' => Icons.restaurant_outlined,
      'shoes' => Icons.directions_walk_outlined,
      'perfumes' => Icons.spa_outlined,
      'incense' => Icons.local_fire_department_outlined,
      'pantry' => Icons.kitchen_outlined,
      _ => Icons.category_outlined,
    };
  }

  bool _matchesHomeFilters(WinhaOffer offer) {
    if (offer.status != OfferStatus.active) return false;

    if (widget.selectedCityKey != 'all' &&
        offer.cityKey != widget.selectedCityKey) {
      return false;
    }

    if (_offerTypeFilter == HomeOfferTypeFilter.featured && !offer.isFeatured) {
      return false;
    }
    if (_offerTypeFilter == HomeOfferTypeFilter.regular && offer.isFeatured) {
      return false;
    }

    switch (_discountFilter) {
      case HomeDiscountFilter.all:
        break;
      case HomeDiscountFilter.upTo30:
        if (offer.discountPercent > 30) return false;
      case HomeDiscountFilter.min20:
        if (offer.discountPercent < 20) return false;
      case HomeDiscountFilter.min30:
        if (offer.discountPercent < 30) return false;
    }

    if (_categoryFilter != null && offer.categoryId != _categoryFilter) {
      return false;
    }

    if (_onlyNearbyFilter && !offer.isNearby) return false;

    final query = _searchController.text.trim().toLowerCase();
    if (query.isNotEmpty) {
      final store = WinhaSampleData.storeById(offer.storeId);
      final haystack =
          '${offer.titleAr} ${offer.titleEn} ${store.nameAr} ${store.nameEn} ${offer.cityAr} ${offer.cityEn}'
              .toLowerCase();
      if (!haystack.contains(query)) return false;
    }

    return true;
  }

  void _openHomeFilterSheet(BuildContext context) {
    final s = WinhaStrings.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: const EdgeInsets.fromLTRB(
            WinhaSpacing.lg,
            0,
            WinhaSpacing.lg,
            WinhaSpacing.xl,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  s.t('تصفية العروض', 'Filter Offers'),
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: WinhaSpacing.sm),

                Text(
                  s.t('نوع العرض', 'Offer Type'),
                  style: Theme.of(ctx).textTheme.labelLarge,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: Text(s.t('الكل', 'All')),
                      selected: _offerTypeFilter == HomeOfferTypeFilter.all,
                      onSelected: (_) {
                        setSheetState(
                          () => _offerTypeFilter = HomeOfferTypeFilter.all,
                        );
                        setState(
                          () => _offerTypeFilter = HomeOfferTypeFilter.all,
                        );
                      },
                    ),
                    ChoiceChip(
                      label: Text(s.t('عروض مميزة', 'Featured Offers')),
                      selected:
                          _offerTypeFilter == HomeOfferTypeFilter.featured,
                      onSelected: (_) {
                        setSheetState(
                          () => _offerTypeFilter = HomeOfferTypeFilter.featured,
                        );
                        setState(
                          () => _offerTypeFilter = HomeOfferTypeFilter.featured,
                        );
                      },
                    ),
                    ChoiceChip(
                      label: Text(s.t('عروض عادية', 'Regular Offers')),
                      selected: _offerTypeFilter == HomeOfferTypeFilter.regular,
                      onSelected: (_) {
                        setSheetState(
                          () => _offerTypeFilter = HomeOfferTypeFilter.regular,
                        );
                        setState(
                          () => _offerTypeFilter = HomeOfferTypeFilter.regular,
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: WinhaSpacing.sm),

                Text(
                  s.t('نسبة الخصم', 'Discount Range'),
                  style: Theme.of(ctx).textTheme.labelLarge,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    ChoiceChip(
                      label: Text(s.t('أي خصم', 'Any')),
                      selected: _discountFilter == HomeDiscountFilter.all,
                      onSelected: (_) {
                        setSheetState(
                          () => _discountFilter = HomeDiscountFilter.all,
                        );
                        setState(
                          () => _discountFilter = HomeDiscountFilter.all,
                        );
                      },
                    ),
                    ChoiceChip(
                      label: Text(s.t('عروض حتى 30%', 'Up to 30%')),
                      selected: _discountFilter == HomeDiscountFilter.upTo30,
                      onSelected: (_) {
                        setSheetState(
                          () => _discountFilter = HomeDiscountFilter.upTo30,
                        );
                        setState(
                          () => _discountFilter = HomeDiscountFilter.upTo30,
                        );
                      },
                    ),
                    ChoiceChip(
                      label: Text(s.t('20% فأكثر', '20%+ OFF')),
                      selected: _discountFilter == HomeDiscountFilter.min20,
                      onSelected: (_) {
                        setSheetState(
                          () => _discountFilter = HomeDiscountFilter.min20,
                        );
                        setState(
                          () => _discountFilter = HomeDiscountFilter.min20,
                        );
                      },
                    ),
                    ChoiceChip(
                      label: Text(s.t('30% فأكثر', '30%+ OFF')),
                      selected: _discountFilter == HomeDiscountFilter.min30,
                      onSelected: (_) {
                        setSheetState(
                          () => _discountFilter = HomeDiscountFilter.min30,
                        );
                        setState(
                          () => _discountFilter = HomeDiscountFilter.min30,
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: WinhaSpacing.sm),

                DropdownButtonFormField<String?>(
                  initialValue: _categoryFilter,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: s.t('القسم', 'Category'),
                  ),
                  items: [
                    DropdownMenuItem<String?>(
                      value: null,
                      child: Text(s.t('جميع الأقسام', 'All Categories')),
                    ),
                    ...WinhaSampleData.categories.map(
                      (c) => DropdownMenuItem<String?>(
                        value: c.id,
                        child: Text(c.label(s)),
                      ),
                    ),
                  ],
                  onChanged: (v) {
                    setSheetState(() => _categoryFilter = v);
                    setState(() => _categoryFilter = v);
                  },
                ),
                const SizedBox(height: 6),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(s.t('العروض القريبة فقط', 'Nearby offers only')),
                  value: _onlyNearbyFilter,
                  onChanged: (v) {
                    setSheetState(() => _onlyNearbyFilter = v);
                    setState(() => _onlyNearbyFilter = v);
                  },
                ),
                const SizedBox(height: WinhaSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          _resetHomeFilters();
                          Navigator.of(ctx).pop();
                        },
                        child: Text(s.t('إعادة ضبط', 'Reset')),
                      ),
                    ),
                    const SizedBox(width: WinhaSpacing.sm),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: Text(s.t('تطبيق', 'Apply')),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);

    final filteredOffers =
        WinhaSampleData.offers.where(_matchesHomeFilters).toList();
    final featuredOffers =
        filteredOffers.where((o) => o.isFeatured).toList();
    final nearbyOffers = filteredOffers.where((o) => o.isNearby).toList();

    final currentCity = WinhaSampleData.cityByKey(widget.selectedCityKey);

    return ListView(
      padding: const EdgeInsets.only(bottom: 108),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            WinhaSpacing.md,
            WinhaSpacing.sm,
            WinhaSpacing.md,
            0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const PreviewModeBanner(compact: true),
              const SizedBox(height: WinhaSpacing.sm),

              // City selector row (Default: All Cities / جميع المدن)
              Row(
                children: [
                  PopupMenuButton<String>(
                    key: const Key('home_city_selector'),
                    onSelected: widget.onCityChanged,
                    itemBuilder: (_) => WinhaSampleData.cities
                        .map(
                          (c) => PopupMenuItem<String>(
                            value: c['key']!,
                            child: Text(s.t(c['ar']!, c['en']!)),
                          ),
                        )
                        .toList(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(WinhaRadii.pill),
                        border: Border.all(color: theme.colorScheme.outline),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            widget.selectedCityKey == 'all'
                                ? Icons.public
                                : Icons.location_on,
                            size: 18,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            s.t(currentCity['ar']!, currentCity['en']!),
                            style: theme.textTheme.labelLarge,
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.keyboard_arrow_down, size: 18),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    s.brandName,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    key: const Key('home_notifications_btn'),
                    tooltip: s.t('الإشعارات', 'Notifications'),
                    onPressed: () => showCustomerNotificationsPreview(context),
                    icon: Icon(
                      Icons.notifications_outlined,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: WinhaSpacing.sm),

              // Search bar (~80% width) + Filter icon box right beside it
              LayoutBuilder(
                builder: (context, constraints) {
                  const gap = 10.0;
                  final searchWidth = constraints.maxWidth * 0.80;
                  final filterBoxWidth =
                      (constraints.maxWidth - searchWidth - gap).clamp(46.0, 96.0);

                  return Row(
                    children: [
                      SizedBox(
                        width: searchWidth,
                        height: 48,
                        child: TextField(
                          key: const Key('home_search_field'),
                          controller: _searchController,
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            hintText: s.t(
                              'ابحث عن مكان أو عرض...',
                              'Search for a place or offer...',
                            ),
                            prefixIcon: const Icon(Icons.search, size: 20),
                            suffixIcon: _searchController.text.isNotEmpty
                                ? IconButton(
                                    onPressed: () {
                                      _searchController.clear();
                                      setState(() {});
                                    },
                                    icon: const Icon(Icons.clear, size: 18),
                                  )
                                : null,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                WinhaRadii.md,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: gap),
                      SizedBox(
                        width: filterBoxWidth,
                        height: 48,
                        child: Material(
                          color: _hasActiveFilters
                              ? theme.colorScheme.primary
                              : theme.colorScheme.surface,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(WinhaRadii.md),
                            side: BorderSide(
                              color: _hasActiveFilters
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.outline,
                            ),
                          ),
                          child: InkWell(
                            key: const Key('home_filter_box_btn'),
                            borderRadius: BorderRadius.circular(WinhaRadii.md),
                            onTap: () => _openHomeFilterSheet(context),
                            child: Center(
                              child: Icon(
                                Icons.tune,
                                color: _hasActiveFilters
                                    ? theme.colorScheme.onPrimary
                                    : theme.colorScheme.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),

              if (_hasActiveFilters) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.filter_alt_outlined,
                      size: 16,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        s.t(
                          'التصفية مفعّلة (${filteredOffers.length} عرض)',
                          'Filters active (${filteredOffers.length} offers)',
                        ),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: _resetHomeFilters,
                      child: Text(s.t('مسح', 'Clear')),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: WinhaSpacing.sm),

              // Compact categories wrap showing all 7 categories from وينها.pdf
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: WinhaSampleData.categories.map((cat) {
                  return InkWell(
                    borderRadius: BorderRadius.circular(WinhaRadii.pill),
                    onTap: () => widget.onSelectCategory(cat.id),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(WinhaRadii.pill),
                        border: Border.all(color: theme.colorScheme.outline),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _iconForCategory(cat.iconKey),
                            size: 16,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            cat.label(s),
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),

        const SizedBox(height: WinhaSpacing.md),

        // Tappable Winha banner carousel navigating to the right offer/category/city
        SizedBox(
          height: 164,
          child: PageView.builder(
            controller: _bannerController,
            itemCount: WinhaSampleData.banners.length,
            onPageChanged: (i) => setState(() => _bannerIndex = i),
            itemBuilder: (context, index) {
              final banner = WinhaSampleData.banners[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(WinhaRadii.lg),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      key: Key('home_banner_${banner.id}'),
                      onTap: () => widget.onTapBanner(banner),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(banner.imageAsset, fit: BoxFit.cover),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  WinhaColors.deepOliveDark.withValues(
                                    alpha: 0.25,
                                  ),
                                  WinhaColors.deepOliveDark.withValues(
                                    alpha: 0.86,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(WinhaSpacing.md),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: WinhaColors.sandAccent,
                                        borderRadius: BorderRadius.circular(
                                          WinhaRadii.pill,
                                        ),
                                      ),
                                      child: Text(
                                        s.t(banner.badgeAr, banner.badgeEn),
                                        style: const TextStyle(
                                          fontFamily: WinhaTheme.fontFamily,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: WinhaColors.deepOliveDark,
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(
                                          alpha: 0.35,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          WinhaRadii.pill,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            s.t('انتقل للعرض', 'Explore'),
                                            style: const TextStyle(
                                              fontFamily: WinhaTheme.fontFamily,
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.w600,
                                              color:
                                                  WinhaColors.lightCardSurface,
                                            ),
                                          ),
                                          const SizedBox(width: 2),
                                          const Icon(
                                            Icons.arrow_forward_ios,
                                            size: 10,
                                            color: WinhaColors.lightCardSurface,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  s.t(banner.titleAr, banner.titleEn),
                                  style: const TextStyle(
                                    fontFamily: WinhaTheme.fontFamily,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: WinhaColors.lightCardSurface,
                                  ),
                                ),
                                Text(
                                  s.t(banner.subtitleAr, banner.subtitleEn),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontFamily: WinhaTheme.fontFamily,
                                    fontSize: 12,
                                    color: WinhaColors.warmCreamBg,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            WinhaSampleData.banners.length,
            (i) => Container(
              width: i == _bannerIndex ? 18 : 7,
              height: 7,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                color: i == _bannerIndex
                    ? theme.colorScheme.primary
                    : theme.colorScheme.outline,
                borderRadius: BorderRadius.circular(WinhaRadii.pill),
              ),
            ),
          ),
        ),

        // Featured Offers (2-column grid by default like the brand mockup, with view toggle)
        if (featuredOffers.isNotEmpty) ...[
          _SectionHeader(
            title: s.t('العروض المميزة', 'Featured Offers'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  key: const Key('home_view_mode_toggle'),
                  tooltip: _isTwoColumnView
                      ? s.t('منظور القائمة', 'List View')
                      : s.t('منظور عمودين', '2-Column View'),
                  onPressed: () =>
                      setState(() => _isTwoColumnView = !_isTwoColumnView),
                  icon: Icon(
                    _isTwoColumnView
                        ? Icons.view_agenda_outlined
                        : Icons.grid_view_rounded,
                    size: 20,
                    color: theme.colorScheme.primary,
                  ),
                ),
                TextButton(
                  onPressed: () => widget.onSelectCategory(null),
                  child: Text(s.t('عرض الكل', 'See all')),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: WinhaSpacing.md),
            child: _OfferItemsCollection(
              offers: featuredOffers,
              twoColumns: _isTwoColumnView,
              onOfferTap: (offer) =>
                  context.push('/customer/offer/${offer.id}'),
            ),
          ),
        ],

        // Nearby Section with explicit Location Enable / Opt-out Preview Toggle
        _SectionHeader(
          title: s.t('بالقرب منك', 'Nearby'),
          trailing: TextButton.icon(
            key: const Key('nearby_location_toggle_btn'),
            onPressed: () => setState(
              () => _locationEnabledPreview = !_locationEnabledPreview,
            ),
            icon: Icon(
              _locationEnabledPreview
                  ? Icons.location_on_outlined
                  : Icons.location_off_outlined,
              size: 17,
            ),
            label: Text(
              _locationEnabledPreview
                  ? s.t('الموقع مفعّل', 'Location On')
                  : s.t('عدم تفعيل الموقع', 'Location Off'),
              style: const TextStyle(fontSize: 12.5),
            ),
          ),
        ),
        if (!_locationEnabledPreview)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: WinhaSpacing.md),
            child: Card(
              key: const Key('nearby_location_disabled_card'),
              child: Padding(
                padding: const EdgeInsets.all(WinhaSpacing.md),
                child: Column(
                  children: [
                    Icon(
                      Icons.location_off_outlined,
                      size: 32,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      s.t(
                        'تم اختيار عدم تفعيل الموقع الجغرافي',
                        'Location access is disabled',
                      ),
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      s.t(
                        'يمكنك التصفح العام لجميع العروض أو السماح بالموقع لمعاينة العروض القريبة.',
                        'You can browse all offers generally or enable location to preview nearby deals.',
                      ),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: WinhaSpacing.xs),
                    OutlinedButton.icon(
                      onPressed: () =>
                          setState(() => _locationEnabledPreview = true),
                      icon: const Icon(Icons.my_location, size: 17),
                      label: Text(s.t('تفعيل الموقع للمعاينة', 'Enable Location Preview')),
                    ),
                  ],
                ),
              ),
            ),
          )
        else if (nearbyOffers.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: WinhaSpacing.md),
            child: _OfferItemsCollection(
              offers: nearbyOffers,
              twoColumns: _isTwoColumnView,
              showDistance: true,
              onOfferTap: (offer) =>
                  context.push('/customer/offer/${offer.id}'),
            ),
          ),

        // All Offers (same rich offer card)
        _SectionHeader(
          title: s.t('جميع العروض', 'All Offers'),
        ),
        if (filteredOffers.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: WinhaSpacing.md),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(WinhaSpacing.lg),
                child: Column(
                  children: [
                    Icon(
                      Icons.search_off_rounded,
                      size: 40,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      s.t(
                        'لا توجد عروض مطابقة للتصفية الحالية',
                        'No offers match your current filters',
                      ),
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    OutlinedButton(
                      onPressed: _resetHomeFilters,
                      child: Text(s.t('إعادة ضبط التصفية', 'Reset Filters')),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: WinhaSpacing.md),
            child: _OfferItemsCollection(
              offers: filteredOffers,
              twoColumns: _isTwoColumnView,
              onOfferTap: (offer) =>
                  context.push('/customer/offer/${offer.id}'),
            ),
          ),
      ],
    );
  }
}

class _OfferItemsCollection extends StatelessWidget {
  const _OfferItemsCollection({
    required this.offers,
    required this.twoColumns,
    required this.onOfferTap,
    this.showDistance = false,
  });

  final List<WinhaOffer> offers;
  final bool twoColumns;
  final ValueChanged<WinhaOffer> onOfferTap;
  final bool showDistance;

  @override
  Widget build(BuildContext context) {
    if (twoColumns) {
      return GridView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: offers.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          mainAxisExtent: 238,
        ),
        itemBuilder: (context, index) {
          final offer = offers[index];
          return WinhaOfferCard(
            offer: offer,
            isGrid: true,
            showDistance: showDistance,
            onTap: () => onOfferTap(offer),
          );
        },
      );
    }

    return Column(
      children: offers
          .map(
            (offer) => Padding(
              padding: const EdgeInsets.only(bottom: WinhaSpacing.sm),
              child: WinhaOfferCard(
                offer: offer,
                showDistance: showDistance,
                onTap: () => onOfferTap(offer),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.trailing,
  });

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        WinhaSpacing.md,
        WinhaSpacing.lg,
        WinhaSpacing.md,
        WinhaSpacing.xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleLarge,
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class _CustomerCategoriesSearchTab extends StatefulWidget {
  const _CustomerCategoriesSearchTab({
    this.initialCategoryId,
    required this.selectedCityKey,
  });

  final String? initialCategoryId;
  final String selectedCityKey;

  @override
  State<_CustomerCategoriesSearchTab> createState() =>
      _CustomerCategoriesSearchTabState();
}

class _CustomerCategoriesSearchTabState
    extends State<_CustomerCategoriesSearchTab> {
  final TextEditingController _searchController = TextEditingController();
  late String? _selectedCategory = widget.initialCategoryId;
  String? _selectedStoreId;
  bool _onlyDiscounted = false;
  bool _onlyNearby = false;
  bool _previewEmptyState = false;
  bool _isTwoColumnView = true;

  @override
  void didUpdateWidget(covariant _CustomerCategoriesSearchTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialCategoryId != oldWidget.initialCategoryId) {
      _selectedCategory = widget.initialCategoryId;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openFilterPanel(BuildContext context) {
    final s = WinhaStrings.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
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
                s.t('تصفية النتائج (معاينة)', 'Filter Results (Preview)'),
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: WinhaSpacing.sm),
              DropdownButtonFormField<String?>(
                initialValue: _selectedCategory,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: s.t('التصنيف', 'Category'),
                ),
                items: [
                  DropdownMenuItem<String?>(
                    value: null,
                    child: Text(s.t('الكل', 'All')),
                  ),
                  ...WinhaSampleData.categories.map(
                    (c) => DropdownMenuItem<String?>(
                      value: c.id,
                      child: Text(c.label(s)),
                    ),
                  ),
                ],
                onChanged: (v) {
                  setSheetState(() => _selectedCategory = v);
                  setState(() => _selectedCategory = v);
                },
              ),
              const SizedBox(height: WinhaSpacing.sm),
              DropdownButtonFormField<String?>(
                initialValue: _selectedStoreId,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: s.t('المتجر', 'Store'),
                ),
                items: [
                  DropdownMenuItem<String?>(
                    value: null,
                    child: Text(s.t('جميع المتاجر', 'All Stores')),
                  ),
                  ...WinhaSampleData.stores.map(
                    (st) => DropdownMenuItem<String?>(
                      value: st.id,
                      child: Text(st.name(s)),
                    ),
                  ),
                ],
                onChanged: (v) {
                  setSheetState(() => _selectedStoreId = v);
                  setState(() => _selectedStoreId = v);
                },
              ),
              const SizedBox(height: 6),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(s.t('الخصومات القوية فقط', 'Featured discounts only')),
                value: _onlyDiscounted,
                onChanged: (v) {
                  setSheetState(() => _onlyDiscounted = v);
                  setState(() => _onlyDiscounted = v);
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(s.t('الأقرب لموقعي', 'Proximity: Nearby only')),
                value: _onlyNearby,
                onChanged: (v) {
                  setSheetState(() => _onlyNearby = v);
                  setState(() => _onlyNearby = v);
                },
              ),
              const SizedBox(height: WinhaSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _selectedCategory = null;
                          _selectedStoreId = null;
                          _onlyDiscounted = false;
                          _onlyNearby = false;
                          _previewEmptyState = false;
                        });
                        Navigator.of(ctx).pop();
                      },
                      child: Text(s.t('إعادة ضبط', 'Reset')),
                    ),
                  ),
                  const SizedBox(width: WinhaSpacing.sm),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: Text(s.t('تطبيق', 'Apply')),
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

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);
    final query = _searchController.text.trim().toLowerCase();
    final cityInfo = WinhaSampleData.cityByKey(widget.selectedCityKey);

    final results = _previewEmptyState
        ? <WinhaOffer>[]
        : WinhaSampleData.offers.where((offer) {
            if (offer.status != OfferStatus.active) return false;
            if (widget.selectedCityKey != 'all' &&
                offer.cityKey != widget.selectedCityKey) {
              return false;
            }
            if (_selectedCategory != null &&
                offer.categoryId != _selectedCategory) {
              return false;
            }
            if (_selectedStoreId != null && offer.storeId != _selectedStoreId) {
              return false;
            }
            if (_onlyDiscounted && !offer.isFeatured) return false;
            if (_onlyNearby && !offer.isNearby) return false;
            if (query.isNotEmpty) {
              final store = WinhaSampleData.storeById(offer.storeId);
              final haystack =
                  '${offer.titleAr} ${offer.titleEn} ${store.nameAr} ${store.nameEn}'
                      .toLowerCase();
              if (!haystack.contains(query)) return false;
            }
            return true;
          }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        WinhaSpacing.md,
        WinhaSpacing.md,
        WinhaSpacing.md,
        108,
      ),
      children: [
        Text(
          s.t('التصنيفات والبحث', 'Categories & Search'),
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: WinhaSpacing.sm),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: s.t('ابحث في العروض والمتاجر...', 'Search offers and stores...'),
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: query.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            _searchController.clear();
                            setState(() {});
                          },
                          icon: const Icon(Icons.clear),
                        )
                      : null,
                ),
              ),
            ),
            const SizedBox(width: WinhaSpacing.xs),
            IconButton.filledTonal(
              tooltip: s.t('التصفية', 'Filters'),
              onPressed: () => _openFilterPanel(context),
              icon: const Icon(Icons.tune),
            ),
          ],
        ),
        const SizedBox(height: WinhaSpacing.sm),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                label: Text(s.t('الكل', 'All')),
                selected: _selectedCategory == null && !_previewEmptyState,
                onSelected: (_) => setState(() {
                  _selectedCategory = null;
                  _previewEmptyState = false;
                }),
              ),
              const SizedBox(width: WinhaSpacing.xs),
              ...WinhaSampleData.categories.map(
                (cat) => Padding(
                  padding: const EdgeInsetsDirectional.only(end: WinhaSpacing.xs),
                  child: ChoiceChip(
                    label: Text(cat.label(s)),
                    selected: _selectedCategory == cat.id && !_previewEmptyState,
                    onSelected: (_) => setState(() {
                      _selectedCategory = cat.id;
                      _previewEmptyState = false;
                    }),
                  ),
                ),
              ),
              FilterChip(
                label: Text(s.t('معاينة حالة الفراغ', 'Preview Empty State')),
                selected: _previewEmptyState,
                onSelected: (v) => setState(() => _previewEmptyState = v),
              ),
            ],
          ),
        ),
        const SizedBox(height: WinhaSpacing.md),

        Row(
          children: [
            Expanded(
              child: Text(
                s.t(
                  'النطاق: ${cityInfo['ar']} • ${results.length} نتيجة',
                  'Scope: ${cityInfo['en']} • ${results.length} results',
                ),
                style: theme.textTheme.bodyMedium,
              ),
            ),
            IconButton(
              key: const Key('search_view_mode_toggle'),
              tooltip: _isTwoColumnView
                  ? s.t('منظور القائمة', 'List View')
                  : s.t('منظور عمودين', '2-Column View'),
              onPressed: () =>
                  setState(() => _isTwoColumnView = !_isTwoColumnView),
              icon: Icon(
                _isTwoColumnView
                    ? Icons.view_agenda_outlined
                    : Icons.grid_view_rounded,
                size: 20,
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),

        if (results.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(WinhaSpacing.xl),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off_rounded,
                    size: 52,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: WinhaSpacing.sm),
                  Text(
                    s.t('لا توجد عروض مطابقة حالياً', 'No matching offers found'),
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    s.t(
                      'جرّب تغيير التصنيف أو مسح عوامل التصفية لمعاينة النتائج.',
                      'Try changing the category or clearing filters to preview results.',
                    ),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: WinhaSpacing.md),
                  OutlinedButton(
                    onPressed: () => setState(() {
                      _searchController.clear();
                      _selectedCategory = null;
                      _selectedStoreId = null;
                      _onlyDiscounted = false;
                      _onlyNearby = false;
                      _previewEmptyState = false;
                    }),
                    child: Text(s.t('عرض العروض التجريبية', 'Show Sample Offers')),
                  ),
                ],
              ),
            ),
          )
        else
          _OfferItemsCollection(
            offers: results,
            twoColumns: _isTwoColumnView,
            showDistance: true,
            onOfferTap: (offer) =>
                context.push('/customer/offer/${offer.id}'),
          ),
      ],
    );
  }
}

class _CustomerFavoritesTab extends StatelessWidget {
  const _CustomerFavoritesTab({
    required this.savedOfferIds,
    required this.onToggleFavorite,
  });

  final Set<String> savedOfferIds;
  final ValueChanged<String> onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);

    final saved = WinhaSampleData.offers
        .where((o) => savedOfferIds.contains(o.id))
        .toList();
    final activeSaved =
        saved.where((o) => o.status != OfferStatus.expired).toList();
    final expiredSaved =
        saved.where((o) => o.status == OfferStatus.expired).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        WinhaSpacing.md,
        WinhaSpacing.md,
        WinhaSpacing.md,
        108,
      ),
      children: [
        Text(s.navFavorites, style: theme.textTheme.headlineMedium),
        const SizedBox(height: 4),
        Text(
          s.t(
            'عروض محفوظة للمعاينة (نشطة ومنتهية)',
            'Preview saved offers (active and expired)',
          ),
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: WinhaSpacing.md),

        Text(
          s.t('العروض النشطة (${activeSaved.length})', 'Active Offers (${activeSaved.length})'),
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 6),
        ...activeSaved.map(
          (offer) => Padding(
            padding: const EdgeInsets.only(bottom: WinhaSpacing.sm),
            child: Stack(
              children: [
                WinhaOfferCard(
                  offer: offer,
                  onTap: () => context.push('/customer/offer/${offer.id}'),
                ),
                PositionedDirectional(
                  bottom: 12,
                  end: 12,
                  child: IconButton.filledTonal(
                    onPressed: () => onToggleFavorite(offer.id),
                    icon: const Icon(Icons.favorite, color: Colors.redAccent),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: WinhaSpacing.md),
        Text(
          s.t('العروض المنتهية (${expiredSaved.length})', 'Expired Offers (${expiredSaved.length})'),
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 6),
        ...expiredSaved.map((offer) {
          final store = WinhaSampleData.storeById(offer.storeId);
          return Card(
            child: ListTile(
              onTap: () => context.push('/customer/offer/${offer.id}'),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(WinhaRadii.sm),
                child: ColorFiltered(
                  colorFilter: const ColorFilter.mode(
                    Colors.grey,
                    BlendMode.saturation,
                  ),
                  child: Image.asset(
                    offer.imageAsset,
                    width: 54,
                    height: 54,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              title: Text(offer.title(s)),
              subtitle: Text('${store.name(s)} • ${offer.period(s)}'),
              trailing: WinhaStatusBadge(
                label: s.t('منتهي', 'Expired'),
                tone: WinhaBadgeTone.error,
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _CustomerAccountTab extends StatelessWidget {
  const _CustomerAccountTab({
    required this.authController,
    required this.preferences,
  });

  final AuthController authController;
  final AppPreferencesController preferences;

  void _showAboutDialog(BuildContext context) {
    final s = WinhaStrings.of(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.t('عن وينها', 'About Winha')),
        content: Text(
          s.t(
            'منصة وينها تربط العملاء بأفضل العروض المحلية من المتاجر والمقاهي والمطاعم والخدمات. هذا الإصدار واجهة معاينة تفاعلية.',
            'Winha connects customers with curated local offers from stores, cafes, restaurants, and services. This build is an interactive UI preview.',
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(s.close),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);
    final session = authController.session;
    final isGuest = session?.isGuest ?? true;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        WinhaSpacing.md,
        WinhaSpacing.md,
        WinhaSpacing.md,
        108,
      ),
      children: [
        Text(
          s.t('الحساب والإعدادات', 'Account & Settings'),
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: WinhaSpacing.sm),

        if (isGuest)
          Card(
            key: const Key('guest_account_prompt_card'),
            child: Padding(
              padding: const EdgeInsets.all(WinhaSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.person_outline,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: WinhaSpacing.xs),
                      Text(
                        s.t('أنت تتصفح كزائر', 'You are browsing as a Guest'),
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    s.t(
                      'سجّل الدخول للوصول إلى بيانات حساب العميل وحفظ العروض وإدارة التنبيهات.',
                      'Sign in to access your customer profile, saved offers, and alert preferences.',
                    ),
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: WinhaSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      key: const Key('guest_prompt_sign_in_btn'),
                      onPressed: authController.signOut,
                      icon: const Icon(Icons.login),
                      label: Text(s.signInButton),
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          Card(
            child: Padding(
              padding: const EdgeInsets.all(WinhaSpacing.md),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    child: const Icon(Icons.person),
                  ),
                  const SizedBox(width: WinhaSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.t(session!.displayNameAr, session.displayNameEn),
                          style: theme.textTheme.titleMedium,
                        ),
                        Text(
                          session.email,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  WinhaStatusBadge(
                    label: s.t('عميل', 'Customer'),
                    tone: WinhaBadgeTone.success,
                  ),
                ],
              ),
            ),
          ),

        const SizedBox(height: WinhaSpacing.md),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.notifications_outlined),
                title: Text(s.t('الإشعارات', 'Notifications')),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showCustomerNotificationsPreview(context),
              ),
              const Divider(height: 1),
              SwitchListTile(
                secondary: const Icon(Icons.language),
                title: Text(s.t('اللغة الإنجليزية (LTR)', 'Arabic Language (RTL)')),
                subtitle: Text(
                  preferences.isArabic
                      ? s.t('الحالي: العربية (RTL)', 'Current: Arabic (RTL)')
                      : s.t('الحالي: الإنجليزية (LTR)', 'Current: English (LTR)'),
                ),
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
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.support_agent_outlined),
                title: Text(s.t('الدعم والمساعدة', 'Support & Help')),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showWinhaPreviewDialog(
                  context,
                  actionLabel: s.t('الدعم والمساعدة', 'Support'),
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(s.t('عن وينها', 'About Winha')),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showAboutDialog(context),
              ),
            ],
          ),
        ),

        if (!isGuest) ...[
          const SizedBox(height: WinhaSpacing.md),
          OutlinedButton.icon(
            onPressed: authController.expireSessionForCheck,
            icon: const Icon(Icons.timer_off_outlined),
            label: Text(s.simulateSessionExpiry),
          ),
          const SizedBox(height: 6),
          FilledButton.tonalIcon(
            key: const Key('customer_sign_out_btn'),
            onPressed: authController.signOut,
            icon: const Icon(Icons.logout),
            label: Text(s.signOut),
          ),
        ],
      ],
    );
  }
}
