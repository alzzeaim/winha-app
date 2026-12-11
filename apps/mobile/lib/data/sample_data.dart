import '../core/l10n/app_strings.dart';

enum OfferStatus {
  draft,
  scheduled,
  active,
  expired,
}

class WinhaCategory {
  final String id;
  final String nameAr;
  final String nameEn;
  final String iconKey;

  const WinhaCategory({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.iconKey,
  });

  String label(WinhaStrings s) => s.t(nameAr, nameEn);
}

class WinhaStore {
  final String id;
  final String nameAr;
  final String nameEn;
  final String aboutAr;
  final String aboutEn;
  final String cityKey;
  final String cityAr;
  final String cityEn;
  final String districtAr;
  final String districtEn;
  final String categoryId;
  final String contactPhone;
  final String websiteUrl;
  final bool showPhonePublicly;
  final bool showWebsitePublicly;
  final String approvalStatusAr;
  final String approvalStatusEn;
  final String subscriptionPlanId;
  final String subscriptionStatusAr;
  final String subscriptionStatusEn;
  final int daysRemaining;
  final int staticViews;
  final int staticClicks;

  const WinhaStore({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.aboutAr,
    required this.aboutEn,
    required this.cityKey,
    required this.cityAr,
    required this.cityEn,
    required this.districtAr,
    required this.districtEn,
    required this.categoryId,
    required this.contactPhone,
    required this.websiteUrl,
    this.showPhonePublicly = true,
    this.showWebsitePublicly = true,
    required this.approvalStatusAr,
    required this.approvalStatusEn,
    required this.subscriptionPlanId,
    required this.subscriptionStatusAr,
    required this.subscriptionStatusEn,
    required this.daysRemaining,
    required this.staticViews,
    required this.staticClicks,
  });

  String name(WinhaStrings s) => s.t(nameAr, nameEn);
  String about(WinhaStrings s) => s.t(aboutAr, aboutEn);
  String location(WinhaStrings s) =>
      '${s.t(districtAr, districtEn)}، ${s.t(cityAr, cityEn)}';
}

class WinhaOffer {
  final String id;
  final String titleAr;
  final String titleEn;
  final String descriptionAr;
  final String descriptionEn;
  final String termsAr;
  final String termsEn;
  final String storeId;
  final String categoryId;
  final String cityKey;
  final String cityAr;
  final String cityEn;
  final int discountPercent;
  final String discountLabelAr;
  final String discountLabelEn;
  final String priceTextAr;
  final String priceTextEn;
  final String originalPriceTextAr;
  final String originalPriceTextEn;
  final String startDateAr;
  final String startDateEn;
  final String periodAr;
  final String periodEn;
  final String distanceAr;
  final String distanceEn;
  final String imageAsset;
  final bool isFeatured;
  final bool isNearby;
  final bool isSavedPreview;
  final OfferStatus status;
  final String? externalUrl;

  const WinhaOffer({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.termsAr,
    required this.termsEn,
    required this.storeId,
    required this.categoryId,
    required this.cityKey,
    required this.cityAr,
    required this.cityEn,
    required this.discountPercent,
    required this.discountLabelAr,
    required this.discountLabelEn,
    required this.priceTextAr,
    required this.priceTextEn,
    required this.originalPriceTextAr,
    required this.originalPriceTextEn,
    required this.startDateAr,
    required this.startDateEn,
    required this.periodAr,
    required this.periodEn,
    required this.distanceAr,
    required this.distanceEn,
    required this.imageAsset,
    required this.isFeatured,
    required this.isNearby,
    required this.isSavedPreview,
    required this.status,
    this.externalUrl,
  });

  String title(WinhaStrings s) => s.t(titleAr, titleEn);
  String description(WinhaStrings s) => s.t(descriptionAr, descriptionEn);
  String terms(WinhaStrings s) => s.t(termsAr, termsEn);
  String discountLabel(WinhaStrings s) => s.t(discountLabelAr, discountLabelEn);
  String priceText(WinhaStrings s) => s.t(priceTextAr, priceTextEn);
  String originalPriceText(WinhaStrings s) =>
      s.t(originalPriceTextAr, originalPriceTextEn);
  String startDate(WinhaStrings s) => s.t(startDateAr, startDateEn);
  String period(WinhaStrings s) => s.t(periodAr, periodEn);
  String distance(WinhaStrings s) => s.t(distanceAr, distanceEn);
}

class WinhaBanner {
  final String id;
  final String titleAr;
  final String titleEn;
  final String subtitleAr;
  final String subtitleEn;
  final String badgeAr;
  final String badgeEn;
  final String imageAsset;
  final String? targetOfferId;
  final String? targetCategoryId;
  final String? targetCityKey;

  const WinhaBanner({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.subtitleAr,
    required this.subtitleEn,
    required this.badgeAr,
    required this.badgeEn,
    required this.imageAsset,
    this.targetOfferId,
    this.targetCategoryId,
    this.targetCityKey,
  });
}

class WinhaPlan {
  final String id;
  final String nameAr;
  final String nameEn;
  final int monthlyPriceSar;
  final int annualPriceSar;
  final int activeOfferLimit;
  final int featuredOfferLimit;
  final List<String> benefitsAr;
  final List<String> benefitsEn;
  final bool isRecommended;

  const WinhaPlan({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.monthlyPriceSar,
    required this.annualPriceSar,
    required this.activeOfferLimit,
    required this.featuredOfferLimit,
    required this.benefitsAr,
    required this.benefitsEn,
    this.isRecommended = false,
  });
}

class WinhaSampleData {
  WinhaSampleData._();

  static const List<Map<String, String>> cities = [
    {'key': 'all', 'ar': 'جميع المدن', 'en': 'All Cities'},
    {'key': 'riyadh', 'ar': 'الرياض', 'en': 'Riyadh'},
    {'key': 'jeddah', 'ar': 'جدة', 'en': 'Jeddah'},
    {'key': 'khobar', 'ar': 'الخبر', 'en': 'Khobar'},
    {'key': 'dammam', 'ar': 'الدمام', 'en': 'Dammam'},
  ];

  // Categories directly aligned with وينها.pdf Section 1:
  // الملابس، الطعام، الأحذية، العطور، البخور والدخون، المؤنة، والأغراض المتنوعة
  static const List<WinhaCategory> categories = [
    WinhaCategory(
      id: 'clothing',
      nameAr: 'الملابس',
      nameEn: 'Clothing',
      iconKey: 'clothing',
    ),
    WinhaCategory(
      id: 'food',
      nameAr: 'الطعام',
      nameEn: 'Food',
      iconKey: 'food',
    ),
    WinhaCategory(
      id: 'shoes',
      nameAr: 'الأحذية',
      nameEn: 'Shoes',
      iconKey: 'shoes',
    ),
    WinhaCategory(
      id: 'perfumes',
      nameAr: 'العطور',
      nameEn: 'Perfumes',
      iconKey: 'perfumes',
    ),
    WinhaCategory(
      id: 'incense',
      nameAr: 'البخور والدخون',
      nameEn: 'Incense & Bakhoor',
      iconKey: 'incense',
    ),
    WinhaCategory(
      id: 'pantry',
      nameAr: 'المؤنة',
      nameEn: 'Pantry',
      iconKey: 'pantry',
    ),
    WinhaCategory(
      id: 'misc',
      nameAr: 'الأغراض المتنوعة',
      nameEn: 'Miscellaneous',
      iconKey: 'misc',
    ),
  ];

  static const List<WinhaBanner> banners = [
    WinhaBanner(
      id: 'bn-1',
      titleAr: 'مواقع وعروض مقترحة في الرياض',
      titleEn: 'Suggested Offers in Riyadh',
      subtitleAr: 'اكتشف أقوى العروض المحلية المختارة لعطلة نهاية الأسبوع',
      subtitleEn: 'Discover curated local weekend deals across Riyadh',
      badgeAr: 'حملة الرياض',
      badgeEn: 'Riyadh Picks',
      imageAsset: 'assets/images/riyadh_skyline.jpg',
      targetCityKey: 'riyadh',
    ),
    WinhaBanner(
      id: 'bn-2',
      titleAr: 'عروض الطعام والقهوة المختصة',
      titleEn: 'Food & Specialty Coffee Deals',
      subtitleAr: 'خصومات تصل إلى 35% في أبرز المطاعم والمحامص المشاركة',
      subtitleEn: 'Up to 35% off at participating dining spots & roasteries',
      badgeAr: 'الطعام',
      badgeEn: 'Food',
      imageAsset: 'assets/images/offer_cafe.jpg',
      targetCategoryId: 'food',
    ),
    WinhaBanner(
      id: 'bn-3',
      titleAr: 'أمسيات الضيافة السعودية',
      titleEn: 'Saudi Hospitality Evenings',
      subtitleAr: 'باقات عائلية وعروض مسائية حصرية لمستخدمي وينها',
      subtitleEn: 'Exclusive family dining and evening offers on Winha',
      badgeAr: 'عروض مميزة',
      badgeEn: 'Featured',
      imageAsset: 'assets/images/offer_dining.jpg',
      targetOfferId: 'of-2',
    ),
  ];

  static const List<WinhaStore> stores = [
    WinhaStore(
      id: 'st-1',
      nameAr: 'محمصة نجد المختصة',
      nameEn: 'Najd Specialty Roastery',
      aboutAr: 'مقهى ومحمصة سعودية متخصصة بالقهوة المختصة والمخبوزات الطازجة يومياً.',
      aboutEn: 'Saudi specialty roastery and cafe serving freshly roasted coffee and artisan pastries.',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      districtAr: 'حي العليا',
      districtEn: 'Al Olaya',
      categoryId: 'food',
      contactPhone: '+966 50 000 1101',
      websiteUrl: 'https://example.winha.demo/najd-roastery',
      approvalStatusAr: 'معتمد من الإدارة',
      approvalStatusEn: 'Admin Approved',
      subscriptionPlanId: 'standard',
      subscriptionStatusAr: 'نشط',
      subscriptionStatusEn: 'Active',
      daysRemaining: 22,
      staticViews: 4820,
      staticClicks: 615,
    ),
    WinhaStore(
      id: 'st-2',
      nameAr: 'مطعم نخبة الدرعية',
      nameEn: 'Diriyah Prime Kitchen',
      aboutAr: 'مطعم ضيافة سعودية ومعاصرة يقدم أطباقاً عائلية وباقات عشاء مختارة.',
      aboutEn: 'Contemporary Saudi dining serving signature family platters and curated evening sets.',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      districtAr: 'حي حطين',
      districtEn: 'Hittin',
      categoryId: 'food',
      contactPhone: '+966 50 000 2202',
      websiteUrl: 'https://example.winha.demo/diriyah-prime',
      approvalStatusAr: 'معتمد من الإدارة',
      approvalStatusEn: 'Admin Approved',
      subscriptionPlanId: 'pro',
      subscriptionStatusAr: 'نشط',
      subscriptionStatusEn: 'Active',
      daysRemaining: 45,
      staticViews: 7310,
      staticClicks: 940,
    ),
    WinhaStore(
      id: 'st-3',
      nameAr: 'دار سدرة للعطور والبخور',
      nameEn: 'Sidra Perfumes & Bakhoor',
      aboutAr: 'متجر متخصص بالعطور الشرقية ودهن العود والبخور والدخون الفاخر.',
      aboutEn: 'Boutique specializing in oriental perfumes, oud oils, and luxury bakhoor.',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      districtAr: 'حي النخيل',
      districtEn: 'Al Nakheel',
      categoryId: 'perfumes',
      contactPhone: '+966 50 000 3303',
      websiteUrl: 'https://example.winha.demo/sidra-boutique',
      approvalStatusAr: 'معتمد من الإدارة',
      approvalStatusEn: 'Admin Approved',
      subscriptionPlanId: 'trial',
      subscriptionStatusAr: 'نشط',
      subscriptionStatusEn: 'Active',
      daysRemaining: 14,
      staticViews: 2940,
      staticClicks: 380,
    ),
    WinhaStore(
      id: 'st-4',
      nameAr: 'ركن الأناقة للأزياء والأحذية',
      nameEn: 'Elegance Apparel & Footwear',
      aboutAr: 'تشكيلة موسمية من الملابس اليومية والأحذية الجلدية والرياضية.',
      aboutEn: 'Seasonal collections of everyday clothing, leather dress shoes, and sneakers.',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      districtAr: 'حي الملقا',
      districtEn: 'Al Malqa',
      categoryId: 'clothing',
      contactPhone: '+966 50 000 4404',
      websiteUrl: 'https://example.winha.demo/elegance-apparel',
      approvalStatusAr: 'معتمد من الإدارة',
      approvalStatusEn: 'Admin Approved',
      subscriptionPlanId: 'growth',
      subscriptionStatusAr: 'نشط',
      subscriptionStatusEn: 'Active',
      daysRemaining: 19,
      staticViews: 5190,
      staticClicks: 710,
    ),
    WinhaStore(
      id: 'st-5',
      nameAr: 'أسواق خيرات المؤنة',
      nameEn: 'Khairat Pantry Market',
      aboutAr: 'مواد تموينية وطازجة وعبوات التوفير المنزلية بأسعار تنافسية.',
      aboutEn: 'Fresh pantry staples, household groceries, and value bundles.',
      cityKey: 'jeddah',
      cityAr: 'جدة',
      cityEn: 'Jeddah',
      districtAr: 'حي الروضة',
      districtEn: 'Al Rawdah',
      categoryId: 'pantry',
      contactPhone: '+966 50 000 5505',
      websiteUrl: 'https://example.winha.demo/khairat-pantry',
      approvalStatusAr: 'معتمد من الإدارة',
      approvalStatusEn: 'Admin Approved',
      subscriptionPlanId: 'growth',
      subscriptionStatusAr: 'نشط',
      subscriptionStatusEn: 'Active',
      daysRemaining: 30,
      staticViews: 3410,
      staticClicks: 420,
    ),
  ];

  static const List<WinhaOffer> offers = [
    WinhaOffer(
      id: 'of-1',
      titleAr: 'قهوة مثلجة + كرواسون فرنسي',
      titleEn: 'Iced Latte + Artisan Croissant',
      descriptionAr: 'عرض الصباح المميز من محمصة نجد مع حبوب محمصة محلياً وخبز طازج يومياً.',
      descriptionEn: 'Signature morning pairing from Najd Roastery with freshly roasted beans and daily baked pastry.',
      termsAr: 'يسري العرض داخل الفروع يومياً من 7 صباحاً حتى 12 ظهراً، ولا يشمل التوصيل.',
      termsEn: 'Valid in-store daily from 7 AM to 12 PM; excludes delivery.',
      storeId: 'st-1',
      categoryId: 'food',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      discountPercent: 30,
      discountLabelAr: 'خصم 30%',
      discountLabelEn: '30% OFF',
      priceTextAr: '29 ر.س',
      priceTextEn: 'SAR 29',
      originalPriceTextAr: '42 ر.س',
      originalPriceTextEn: 'SAR 42',
      startDateAr: '2026/12/01 • 07:00 ص',
      startDateEn: 'Dec 1, 2026 • 07:00 AM',
      periodAr: 'ينتهي 2026/12/20 • 11:59 م',
      periodEn: 'Ends Dec 20, 2026 • 11:59 PM',
      distanceAr: '1.1 كم',
      distanceEn: '1.1 km',
      imageAsset: 'assets/images/offer_cafe.jpg',
      isFeatured: true,
      isNearby: true,
      isSavedPreview: true,
      status: OfferStatus.active,
      externalUrl: 'https://example.winha.demo/offers/of-1',
    ),
    WinhaOffer(
      id: 'of-2',
      titleAr: 'وجبة عشاء لشخصين مع مقبلات',
      titleEn: 'Dinner for Two with Starters',
      descriptionAr: 'تجربة ضيافة سعودية معاصرة تشمل طبقين رئيسيين ومقبلات مختارة ومشروبات.',
      descriptionEn: 'Contemporary Saudi hospitality dinner including two mains, shared starters, and beverages.',
      termsAr: 'يشترط الحضور للفرع أو الحجز المسبق، ولا يُدمج مع قسائم خصم أخرى.',
      termsEn: 'Dine-in or prior reservation required; cannot be combined with other vouchers.',
      storeId: 'st-2',
      categoryId: 'food',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      discountPercent: 25,
      discountLabelAr: 'خصم 25%',
      discountLabelEn: '25% OFF',
      priceTextAr: '185 ر.س',
      priceTextEn: 'SAR 185',
      originalPriceTextAr: '246 ر.س',
      originalPriceTextEn: 'SAR 246',
      startDateAr: '2026/12/05 • 05:00 م',
      startDateEn: 'Dec 5, 2026 • 05:00 PM',
      periodAr: 'ينتهي 2026/12/28 • 10:30 م',
      periodEn: 'Ends Dec 28, 2026 • 10:30 PM',
      distanceAr: '2.4 كم',
      distanceEn: '2.4 km',
      imageAsset: 'assets/images/offer_dining.jpg',
      isFeatured: true,
      isNearby: true,
      isSavedPreview: true,
      status: OfferStatus.active,
      externalUrl: 'https://example.winha.demo/offers/of-2',
    ),
    WinhaOffer(
      id: 'of-3',
      titleAr: 'مجموعة العود والعنبر الفاخرة',
      titleEn: 'Signature Oud & Amber Gift Set',
      descriptionAr: 'تغليف فاخر مناسب للهدايا مع عطر مركز 100 مل وعينة سفر مجانية.',
      descriptionEn: 'Luxury gift packaging with a 100ml extrait perfume and complimentary travel atomizer.',
      termsAr: 'الكمية محدودة حتى نفاذ المخزون، شامل الضريبة والتغليف المجاني.',
      termsEn: 'Limited stock while supplies last; VAT and gift wrapping included.',
      storeId: 'st-3',
      categoryId: 'perfumes',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      discountPercent: 20,
      discountLabelAr: 'خصم 20%',
      discountLabelEn: '20% OFF',
      priceTextAr: '240 ر.س',
      priceTextEn: 'SAR 240',
      originalPriceTextAr: '300 ر.س',
      originalPriceTextEn: 'SAR 300',
      startDateAr: '2026/12/01 • 10:00 ص',
      startDateEn: 'Dec 1, 2026 • 10:00 AM',
      periodAr: 'ينتهي 2026/12/31 • 11:00 م',
      periodEn: 'Ends Dec 31, 2026 • 11:00 PM',
      distanceAr: '3.8 كم',
      distanceEn: '3.8 km',
      imageAsset: 'assets/images/riyadh_skyline.jpg',
      isFeatured: true,
      isNearby: false,
      isSavedPreview: false,
      status: OfferStatus.active,
      externalUrl: 'https://example.winha.demo/offers/of-3',
    ),
    WinhaOffer(
      id: 'of-4',
      titleAr: 'تشكيلة الشتاء للملابس والأحذية',
      titleEn: 'Winter Apparel & Footwear Offer',
      descriptionAr: 'تخفيض موسمي على الجاكيتات والأحذية الجلدية المختارة في فرع الملقا.',
      descriptionEn: 'Seasonal markdown on selected winter jackets and leather footwear at Al Malqa branch.',
      termsAr: 'الاستبدال متاح خلال 7 أيام وفق الفاتورة، يسري على القطع المحددة.',
      termsEn: '7-day exchange with receipt; valid on marked seasonal items.',
      storeId: 'st-4',
      categoryId: 'clothing',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      discountPercent: 40,
      discountLabelAr: 'خصم 40%',
      discountLabelEn: '40% OFF',
      priceTextAr: '180 ر.س',
      priceTextEn: 'SAR 180',
      originalPriceTextAr: '300 ر.س',
      originalPriceTextEn: 'SAR 300',
      startDateAr: '2026/12/03 • 09:00 ص',
      startDateEn: 'Dec 3, 2026 • 09:00 AM',
      periodAr: 'ينتهي 2026/12/26 • 11:59 م',
      periodEn: 'Ends Dec 26, 2026 • 11:59 PM',
      distanceAr: '1.9 كم',
      distanceEn: '1.9 km',
      imageAsset: 'assets/images/riyadh_skyline.jpg',
      isFeatured: false,
      isNearby: true,
      isSavedPreview: false,
      status: OfferStatus.active,
      externalUrl: 'https://example.winha.demo/offers/of-4',
    ),
    WinhaOffer(
      id: 'of-9',
      titleAr: 'أحذية رياضية مريحة للمشي',
      titleEn: 'Comfort Walking Sneakers',
      descriptionAr: 'تخفيض خاص على تشكيلة الأحذية الرياضية اليومية بمقاسات متعددة.',
      descriptionEn: 'Special deal on everyday comfort walking sneakers across all sizes.',
      termsAr: 'الخصم يطبق تلقائياً عند الدفع في المتجر.',
      termsEn: 'Discount applies automatically at store checkout.',
      storeId: 'st-4',
      categoryId: 'shoes',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      discountPercent: 30,
      discountLabelAr: 'خصم 30%',
      discountLabelEn: '30% OFF',
      priceTextAr: '175 ر.س',
      priceTextEn: 'SAR 175',
      originalPriceTextAr: '250 ر.س',
      originalPriceTextEn: 'SAR 250',
      startDateAr: '2026/12/04 • 10:00 ص',
      startDateEn: 'Dec 4, 2026 • 10:00 AM',
      periodAr: 'ينتهي 2026/12/27 • 11:00 م',
      periodEn: 'Ends Dec 27, 2026 • 11:00 PM',
      distanceAr: '1.9 كم',
      distanceEn: '1.9 km',
      imageAsset: 'assets/images/riyadh_skyline.jpg',
      isFeatured: false,
      isNearby: true,
      isSavedPreview: false,
      status: OfferStatus.active,
    ),
    WinhaOffer(
      id: 'of-10',
      titleAr: 'عود مروكي وبخور ملكي فاخر',
      titleEn: 'Royal Maroki Oud & Bakhoor',
      descriptionAr: 'أوقية بخور مروكي طبيعي محسن مع مبخرة يدوية هدية.',
      descriptionEn: 'Premium Maroki oud incense pack with complimentary artisan burner.',
      termsAr: 'متوفر في الفرع وعبر المتجر الإلكتروني.',
      termsEn: 'Available in-store and via merchant link.',
      storeId: 'st-3',
      categoryId: 'incense',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      discountPercent: 25,
      discountLabelAr: 'خصم 25%',
      discountLabelEn: '25% OFF',
      priceTextAr: '150 ر.س',
      priceTextEn: 'SAR 150',
      originalPriceTextAr: '200 ر.س',
      originalPriceTextEn: 'SAR 200',
      startDateAr: '2026/12/06 • 04:00 م',
      startDateEn: 'Dec 6, 2026 • 04:00 PM',
      periodAr: 'ينتهي 2026/12/30 • 11:30 م',
      periodEn: 'Ends Dec 30, 2026 • 11:30 PM',
      distanceAr: '3.8 كم',
      distanceEn: '3.8 km',
      imageAsset: 'assets/images/riyadh_skyline.jpg',
      isFeatured: true,
      isNearby: false,
      isSavedPreview: false,
      status: OfferStatus.active,
    ),
    WinhaOffer(
      id: 'of-8',
      titleAr: 'سلة المؤنة العائلية الشهرية',
      titleEn: 'Monthly Family Pantry Basket',
      descriptionAr: 'توفير على الزيوت والأرز والتمور والبهارات في سلة متكاملة.',
      descriptionEn: 'Complete household pantry bundle featuring oils, rice, dates, and spices.',
      termsAr: 'حد أقصى سلتان لكل عميل في اليوم.',
      termsEn: 'Maximum 2 baskets per customer per day.',
      storeId: 'st-5',
      categoryId: 'pantry',
      cityKey: 'jeddah',
      cityAr: 'جدة',
      cityEn: 'Jeddah',
      discountPercent: 35,
      discountLabelAr: 'خصم 35%',
      discountLabelEn: '35% OFF',
      priceTextAr: '129 ر.س',
      priceTextEn: 'SAR 129',
      originalPriceTextAr: '198 ر.س',
      originalPriceTextEn: 'SAR 198',
      startDateAr: '2026/12/01 • 08:00 ص',
      startDateEn: 'Dec 1, 2026 • 08:00 AM',
      periodAr: 'ينتهي 2026/12/29 • 11:30 م',
      periodEn: 'Ends Dec 29, 2026 • 11:30 PM',
      distanceAr: '1.6 كم',
      distanceEn: '1.6 km',
      imageAsset: 'assets/images/offer_dining.jpg',
      isFeatured: true,
      isNearby: true,
      isSavedPreview: false,
      status: OfferStatus.active,
      externalUrl: 'https://example.winha.demo/offers/of-8',
    ),
    WinhaOffer(
      id: 'of-11',
      titleAr: 'منظمات منزلية وإكسسوارات متنوعة',
      titleEn: 'Home Organizers & Lifestyle Bundle',
      descriptionAr: 'باقة أغراض متنوعة عملية للمنزل والمكتب بخصم فوري.',
      descriptionEn: 'Practical home & desk lifestyle assortment with instant markdown.',
      termsAr: 'العرض ساري حتى نفاذ الكمية.',
      termsEn: 'Valid while stocks last.',
      storeId: 'st-4',
      categoryId: 'misc',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      discountPercent: 20,
      discountLabelAr: 'خصم 20%',
      discountLabelEn: '20% OFF',
      priceTextAr: '64 ر.س',
      priceTextEn: 'SAR 64',
      originalPriceTextAr: '80 ر.س',
      originalPriceTextEn: 'SAR 80',
      startDateAr: '2026/12/05 • 09:00 ص',
      startDateEn: 'Dec 5, 2026 • 09:00 AM',
      periodAr: 'ينتهي 2026/12/24 • 11:00 م',
      periodEn: 'Ends Dec 24, 2026 • 11:00 PM',
      distanceAr: '2.1 كم',
      distanceEn: '2.1 km',
      imageAsset: 'assets/images/offer_cafe.jpg',
      isFeatured: false,
      isNearby: false,
      isSavedPreview: false,
      status: OfferStatus.active,
    ),
    WinhaOffer(
      id: 'of-5',
      titleAr: 'بوكس حبوب القهوة المختصة (500 جم)',
      titleEn: 'Specialty Coffee Beans Box (500g)',
      descriptionAr: 'حمصتان مختلفتان جاهزتان للتحضير المنزلي مع إرشادات الاستخلاص.',
      descriptionEn: 'Two curated single-origin roasts packed for home brewing with recipe cards.',
      termsAr: 'يبدأ العرض تلقائياً في الموعد المحدد.',
      termsEn: 'Starts automatically on the scheduled date.',
      storeId: 'st-1',
      categoryId: 'food',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      discountPercent: 15,
      discountLabelAr: 'خصم 15%',
      discountLabelEn: '15% OFF',
      priceTextAr: '78 ر.س',
      priceTextEn: 'SAR 78',
      originalPriceTextAr: '92 ر.س',
      originalPriceTextEn: 'SAR 92',
      startDateAr: '2026/12/15 • 09:00 ص',
      startDateEn: 'Dec 15, 2026 • 09:00 AM',
      periodAr: 'يبدأ 2026/12/15 • 09:00 ص',
      periodEn: 'Starts Dec 15, 2026 • 09:00 AM',
      distanceAr: '1.1 كم',
      distanceEn: '1.1 km',
      imageAsset: 'assets/images/offer_cafe.jpg',
      isFeatured: false,
      isNearby: false,
      isSavedPreview: false,
      status: OfferStatus.scheduled,
      externalUrl: 'https://example.winha.demo/offers/of-5',
    ),
    WinhaOffer(
      id: 'of-6',
      titleAr: 'عرض الضيافة الصباحية — مسودة',
      titleEn: 'Morning Hospitality — Draft',
      descriptionAr: 'مسودة عرض تجريبي قيد التجهيز للنشر في فرع العليا.',
      descriptionEn: 'Draft preview offer prepared for the Al Olaya branch.',
      termsAr: 'شروط مسودة قيد الإعداد.',
      termsEn: 'Draft terms pending review.',
      storeId: 'st-1',
      categoryId: 'food',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      discountPercent: 20,
      discountLabelAr: 'خصم 20%',
      discountLabelEn: '20% OFF',
      priceTextAr: '45 ر.س',
      priceTextEn: 'SAR 45',
      originalPriceTextAr: '56 ر.س',
      originalPriceTextEn: 'SAR 56',
      startDateAr: '2026/12/18 • 08:00 ص',
      startDateEn: 'Dec 18, 2026 • 08:00 AM',
      periodAr: 'مسودة — 2026/12/18 • 08:00 ص',
      periodEn: 'Draft — Dec 18, 2026 • 08:00 AM',
      distanceAr: '1.1 كم',
      distanceEn: '1.1 km',
      imageAsset: 'assets/images/offer_cafe.jpg',
      isFeatured: false,
      isNearby: false,
      isSavedPreview: false,
      status: OfferStatus.draft,
    ),
    WinhaOffer(
      id: 'of-7',
      titleAr: 'باقة اليوم الوطني للقهوة والحلى',
      titleEn: 'Seasonal Coffee & Dessert Bundle',
      descriptionAr: 'عرض موسمي منتهي للمعاينة في قسم العروض المنتهية والمفضلة.',
      descriptionEn: 'Past seasonal bundle shown for expired-offer preview states.',
      termsAr: 'انتهت مدة العرض وتم إيقاف ظهوره تلقائياً.',
      termsEn: 'Offer duration ended and hidden automatically.',
      storeId: 'st-1',
      categoryId: 'food',
      cityKey: 'riyadh',
      cityAr: 'الرياض',
      cityEn: 'Riyadh',
      discountPercent: 25,
      discountLabelAr: 'منتهي',
      discountLabelEn: 'Expired',
      priceTextAr: '55 ر.س',
      priceTextEn: 'SAR 55',
      originalPriceTextAr: '74 ر.س',
      originalPriceTextEn: 'SAR 74',
      startDateAr: '2026/11/20 • 08:00 ص',
      startDateEn: 'Nov 20, 2026 • 08:00 AM',
      periodAr: 'انتهى 2026/11/30 • 11:59 م',
      periodEn: 'Ended Nov 30, 2026 • 11:59 PM',
      distanceAr: '1.1 كم',
      distanceEn: '1.1 km',
      imageAsset: 'assets/images/offer_cafe.jpg',
      isFeatured: false,
      isNearby: false,
      isSavedPreview: true,
      status: OfferStatus.expired,
    ),
  ];

  // Plans combining وينها.pdf (50 / 150 / 500 SAR) and prompt (150 / 250 / 500 SAR)
  static const List<WinhaPlan> plans = [
    WinhaPlan(
      id: 'trial',
      nameAr: 'باقة الانطلاق التجريبية',
      nameEn: 'Starter Trial Plan',
      monthlyPriceSar: 50,
      annualPriceSar: 500,
      activeOfferLimit: 3,
      featuredOfferLimit: 0,
      benefitsAr: [
        'سعر تجريبي مبدئي لإضافة المتجر في وينها',
        'إدارة حتى 3 عروض نشطة شهرياً',
        'ظهور ضمن التصنيفات والبحث العام',
      ],
      benefitsEn: [
        'Introductory trial rate to list your store on Winha',
        'Manage up to 3 active offers per month',
        'Appear in category & general search results',
      ],
    ),
    WinhaPlan(
      id: 'standard',
      nameAr: 'الباقة الأساسية',
      nameEn: 'Standard Plan',
      monthlyPriceSar: 150,
      annualPriceSar: 1500,
      activeOfferLimit: 5,
      featuredOfferLimit: 1,
      benefitsAr: [
        'صفحة متجر مستقلة ومعتمدة في وينها',
        'حتى 5 عروض نشطة مع جدولة تاريخ البداية والنهاية',
        'عرض مميز واحد ضمن الواجهة الرئيسية',
      ],
      benefitsEn: [
        'Verified standalone store page on Winha',
        'Up to 5 active offers with start/end scheduling',
        '1 featured offer placement on Home',
      ],
    ),
    WinhaPlan(
      id: 'growth',
      nameAr: 'باقة النمو',
      nameEn: 'Growth Plan',
      monthlyPriceSar: 250,
      annualPriceSar: 2500,
      activeOfferLimit: 15,
      featuredOfferLimit: 4,
      benefitsAr: [
        'حتى 15 عرضاً نشطاً في نفس الوقت',
        '4 عروض مميزة مع أولوية في البحث',
        'تقارير المشاهدات والنقرات التفصيلية',
      ],
      benefitsEn: [
        'Up to 15 concurrent active offers',
        '4 featured offers with search boost',
        'Detailed views and clicks metrics',
      ],
      isRecommended: true,
    ),
    WinhaPlan(
      id: 'pro',
      nameAr: 'الباقة الاحترافية المدارة',
      nameEn: 'Pro Managed Plan',
      monthlyPriceSar: 500,
      annualPriceSar: 5000,
      activeOfferLimit: 50,
      featuredOfferLimit: 12,
      benefitsAr: [
        'خدمة تجهيز ونشر العروض نيابة عن التاجر',
        'حتى 50 عرضاً نشطاً و12 عرضاً مميزاً',
        'ظهور في حملات المدينة ودعم أولوية',
      ],
      benefitsEn: [
        'Managed offer preparation & publishing on your behalf',
        'Up to 50 active offers and 12 featured slots',
        'City campaign spotlight & priority support',
      ],
    ),
  ];

  static WinhaStore storeById(String id) {
    return stores.firstWhere((s) => s.id == id, orElse: () => stores.first);
  }

  static WinhaCategory categoryById(String id) {
    return categories.firstWhere(
      (c) => c.id == id,
      orElse: () => categories.last,
    );
  }

  static Map<String, String> cityByKey(String key) {
    return cities.firstWhere(
      (c) => c['key'] == key,
      orElse: () => cities.first,
    );
  }
}
