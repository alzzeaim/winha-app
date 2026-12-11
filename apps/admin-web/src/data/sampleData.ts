export interface AdminStoreItem {
  id: string;
  nameAr: string;
  nameEn: string;
  ownerAr: string;
  ownerEn: string;
  cityAr: string;
  cityEn: string;
  categoryAr: string;
  categoryEn: string;
  status: 'pending' | 'approved' | 'rejected' | 'suspended';
  planNameAr: string;
  planNameEn: string;
  offersCount: number;
  contact: string;
  link: string;
}

export interface AdminOfferItem {
  id: string;
  titleAr: string;
  titleEn: string;
  storeAr: string;
  storeEn: string;
  categoryAr: string;
  categoryEn: string;
  priceSar: number;
  discountLabelAr: string;
  discountLabelEn: string;
  status: 'active' | 'scheduled' | 'draft' | 'expired';
  featured: boolean;
  periodAr: string;
  periodEn: string;
}

export interface AdminCategoryItem {
  id: string;
  nameAr: string;
  nameEn: string;
  activeOffers: number;
  featuredCount: number;
}

export interface AdminPlanItem {
  id: string;
  nameAr: string;
  nameEn: string;
  monthlySar: number;
  annualSar: number;
  activeLimit: number;
  featuredLimit: number;
  benefitsAr: string[];
  benefitsEn: string[];
}

export interface AdminSubscriptionItem {
  id: string;
  storeAr: string;
  storeEn: string;
  planAr: string;
  planEn: string;
  billingCycleAr: string;
  billingCycleEn: string;
  amountSar: number;
  status: 'active' | 'expiring' | 'pending';
  renewalDate: string;
}

export interface AdminReportItem {
  id: string;
  offerTitleAr: string;
  offerTitleEn: string;
  storeAr: string;
  storeEn: string;
  reasonAr: string;
  reasonEn: string;
  detailsAr: string;
  detailsEn: string;
  reportedAt: string;
  status: 'open' | 'reviewed';
}

export interface AdminBannerItem {
  id: string;
  order: number;
  titleAr: string;
  titleEn: string;
  subtitleAr: string;
  subtitleEn: string;
  cityAr: string;
  cityEn: string;
  imageUrl: string;
  active: boolean;
}

export const SAMPLE_STORES: AdminStoreItem[] = [
  {
    id: 'st-101',
    nameAr: 'محمصة نجد المختصة',
    nameEn: 'Najd Specialty Roastery',
    ownerAr: 'خالد السبيعي (مالك مسجل)',
    ownerEn: 'Khalid Al-Subaie (Verified Owner)',
    cityAr: 'الرياض — حي العليا',
    cityEn: 'Riyadh — Al Olaya',
    categoryAr: 'الطعام',
    categoryEn: 'Food',
    status: 'approved',
    planNameAr: 'الباقة الأساسية (150 ر.س)',
    planNameEn: 'Standard (SAR 150)',
    offersCount: 4,
    contact: '+966 50 000 1101',
    link: 'https://example.winha.demo/najd-roastery',
  },
  {
    id: 'st-102',
    nameAr: 'دار سدرة للعطور والبخور',
    nameEn: 'Sidra Perfumes & Bakhoor',
    ownerAr: 'نورة القحطاني (ممثلة المتجر)',
    ownerEn: 'Noura Al-Qahtani (Store Representative)',
    cityAr: 'الرياض — حي النخيل',
    cityEn: 'Riyadh — Al Nakheel',
    categoryAr: 'العطور',
    categoryEn: 'Perfumes',
    status: 'pending',
    planNameAr: 'باقة الانطلاق التجريبية (50 ر.س)',
    planNameEn: 'Starter Trial (SAR 50)',
    offersCount: 1,
    contact: '+966 50 000 2204',
    link: 'https://example.winha.demo/sidra-boutique',
  },
  {
    id: 'st-103',
    nameAr: 'مطعم نخبة الدرعية',
    nameEn: 'Diriyah Prime Kitchen',
    ownerAr: 'فهد الدوسري (مالك مسجل)',
    ownerEn: 'Fahad Al-Dosari (Verified Owner)',
    cityAr: 'الرياض — حي حطين',
    cityEn: 'Riyadh — Hittin',
    categoryAr: 'الطعام',
    categoryEn: 'Food',
    status: 'approved',
    planNameAr: 'الباقة الاحترافية المدارة (500 ر.س)',
    planNameEn: 'Pro Managed (SAR 500)',
    offersCount: 9,
    contact: '+966 50 000 2202',
    link: 'https://example.winha.demo/diriyah-prime',
  },
  {
    id: 'st-104',
    nameAr: 'ركن الأناقة للأزياء والأحذية',
    nameEn: 'Elegance Apparel & Footwear',
    ownerAr: 'سلطان الحربي (مالك مسجل)',
    ownerEn: 'Sultan Al-Harbi (Verified Owner)',
    cityAr: 'الرياض — حي الملقا',
    cityEn: 'Riyadh — Al Malqa',
    categoryAr: 'الملابس',
    categoryEn: 'Clothing',
    status: 'suspended',
    planNameAr: 'باقة النمو (250 ر.س)',
    planNameEn: 'Growth (SAR 250)',
    offersCount: 2,
    contact: '+966 50 000 5509',
    link: 'https://example.winha.demo/elegance-apparel',
  },
];

export const SAMPLE_OFFERS: AdminOfferItem[] = [
  {
    id: 'of-1',
    titleAr: 'قهوة مثلجة + كرواسون فرنسي',
    titleEn: 'Iced Latte + Artisan Croissant',
    storeAr: 'محمصة نجد المختصة',
    storeEn: 'Najd Specialty Roastery',
    categoryAr: 'الطعام',
    categoryEn: 'Food',
    priceSar: 29,
    discountLabelAr: 'خصم 30%',
    discountLabelEn: '30% OFF',
    status: 'active',
    featured: true,
    periodAr: '10 - 20 ديسمبر',
    periodEn: 'Dec 10 - Dec 20',
  },
  {
    id: 'of-2',
    titleAr: 'مجموعة العود والعنبر الفاخرة',
    titleEn: 'Signature Oud & Amber Gift Set',
    storeAr: 'دار سدرة للعطور والبخور',
    storeEn: 'Sidra Perfumes & Bakhoor',
    categoryAr: 'العطور',
    categoryEn: 'Perfumes',
    priceSar: 240,
    discountLabelAr: 'خصم 20%',
    discountLabelEn: '20% OFF',
    status: 'active',
    featured: true,
    periodAr: '1 - 31 ديسمبر',
    periodEn: 'Dec 1 - Dec 31',
  },
  {
    id: 'of-3',
    titleAr: 'تشكيلة الشتاء للملابس والأحذية',
    titleEn: 'Winter Apparel & Footwear Offer',
    storeAr: 'ركن الأناقة للأزياء والأحذية',
    storeEn: 'Elegance Apparel & Footwear',
    categoryAr: 'الملابس',
    categoryEn: 'Clothing',
    priceSar: 180,
    discountLabelAr: 'خصم 40%',
    discountLabelEn: '40% OFF',
    status: 'scheduled',
    featured: false,
    periodAr: 'يبدأ 15 ديسمبر',
    periodEn: 'Starts Dec 15',
  },
  {
    id: 'of-4',
    titleAr: 'باقة اليوم الوطني للقهوة والحلى',
    titleEn: 'Seasonal Coffee & Dessert Bundle',
    storeAr: 'محمصة نجد المختصة',
    storeEn: 'Najd Specialty Roastery',
    categoryAr: 'الطعام',
    categoryEn: 'Food',
    priceSar: 55,
    discountLabelAr: 'منتهي',
    discountLabelEn: 'Expired',
    status: 'expired',
    featured: false,
    periodAr: 'انتهى 30 نوفمبر',
    periodEn: 'Ended Nov 30',
  },
];

export const SAMPLE_CATEGORIES: AdminCategoryItem[] = [
  { id: 'clothing', nameAr: 'الملابس', nameEn: 'Clothing', activeOffers: 34, featuredCount: 6 },
  { id: 'food', nameAr: 'الطعام', nameEn: 'Food', activeOffers: 48, featuredCount: 10 },
  { id: 'shoes', nameAr: 'الأحذية', nameEn: 'Shoes', activeOffers: 22, featuredCount: 4 },
  { id: 'perfumes', nameAr: 'العطور', nameEn: 'Perfumes', activeOffers: 29, featuredCount: 7 },
  { id: 'incense', nameAr: 'البخور والدخون', nameEn: 'Incense & Bakhoor', activeOffers: 18, featuredCount: 5 },
  { id: 'pantry', nameAr: 'المؤنة', nameEn: 'Pantry', activeOffers: 25, featuredCount: 4 },
  { id: 'misc', nameAr: 'الأغراض المتنوعة', nameEn: 'Miscellaneous', activeOffers: 16, featuredCount: 3 },
];

export const SAMPLE_PLANS: AdminPlanItem[] = [
  {
    id: 'trial',
    nameAr: 'باقة الانطلاق التجريبية',
    nameEn: 'Starter Trial Plan',
    monthlySar: 50,
    annualSar: 500,
    activeLimit: 3,
    featuredLimit: 0,
    benefitsAr: ['سعر تجريبي مبدئي لإضافة المتجر', 'إدارة حتى 3 عروض', 'الظهور في التصنيفات والبحث'],
    benefitsEn: ['Introductory trial store listing', 'Manage up to 3 offers', 'Category & search visibility'],
  },
  {
    id: 'standard',
    nameAr: 'الباقة الأساسية',
    nameEn: 'Standard Plan',
    monthlySar: 150,
    annualSar: 1500,
    activeLimit: 5,
    featuredLimit: 1,
    benefitsAr: ['صفحة متجر موثقة', 'حتى 5 عروض نشطة', 'عرض مميز واحد'],
    benefitsEn: ['Verified store profile', 'Up to 5 active offers', '1 featured offer slot'],
  },
  {
    id: 'growth',
    nameAr: 'باقة النمو',
    nameEn: 'Growth Plan',
    monthlySar: 250,
    annualSar: 2500,
    activeLimit: 15,
    featuredLimit: 4,
    benefitsAr: ['حتى 15 عرضاً نشطاً', '4 عروض مميزة', 'تقارير المشاهدات والنقرات'],
    benefitsEn: ['Up to 15 active offers', '4 featured offers', 'Views & clicks analytics'],
  },
  {
    id: 'pro',
    nameAr: 'الباقة الاحترافية المدارة',
    nameEn: 'Pro Managed Plan',
    monthlySar: 500,
    annualSar: 5000,
    activeLimit: 50,
    featuredLimit: 12,
    benefitsAr: ['تجهيز ونشر العروض نيابة عن التاجر', 'حتى 50 عرضاً نشطاً و12 عرضاً مميزاً', 'ظهور في حملات المدينة'],
    benefitsEn: ['Managed offer prep & publishing', 'Up to 50 active & 12 featured offers', 'City campaign spotlight'],
  },
];

export const SAMPLE_SUBSCRIPTIONS: AdminSubscriptionItem[] = [
  {
    id: 'sub-1',
    storeAr: 'مطعم نخبة الدرعية',
    storeEn: 'Diriyah Prime Kitchen',
    planAr: 'الباقة الاحترافية',
    planEn: 'Pro Plan',
    billingCycleAr: 'شهري',
    billingCycleEn: 'Monthly',
    amountSar: 500,
    status: 'active',
    renewalDate: '2027-01-22',
  },
  {
    id: 'sub-2',
    storeAr: 'محمصة نجد المختصة',
    storeEn: 'Najd Specialty Roastery',
    planAr: 'باقة النمو',
    planEn: 'Growth Plan',
    billingCycleAr: 'شهري',
    billingCycleEn: 'Monthly',
    amountSar: 250,
    status: 'expiring',
    renewalDate: '2026-12-30',
  },
  {
    id: 'sub-3',
    storeAr: 'متجر أطياف العود',
    storeEn: 'Atyaf Oud Boutique',
    planAr: 'الباقة الأساسية',
    planEn: 'Basic Plan',
    billingCycleAr: 'سنوي',
    billingCycleEn: 'Annual',
    amountSar: 1500,
    status: 'pending',
    renewalDate: '2027-12-08',
  },
];

export const SAMPLE_REPORTS: AdminReportItem[] = [
  {
    id: 'rep-1',
    offerTitleAr: 'صيانة شاشة سريعة مع ضمان',
    offerTitleEn: 'Express Screen Repair with Warranty',
    storeAr: 'ورشة سرعة لصيانة الجوالات',
    storeEn: 'Speed Mobile Repair',
    reasonAr: 'السعر أو الخصم غير مطابق',
    reasonEn: 'Price or discount mismatch',
    detailsAr: 'أبلغ عميل أن السعر الفعلي في الفرع يختلف عن السعر المعروض في البطاقة.',
    detailsEn: 'Customer reported that in-branch price differed from the card preview.',
    reportedAt: '2026-12-07 18:40',
    status: 'open',
  },
  {
    id: 'rep-2',
    offerTitleAr: 'باقة اليوم الوطني للقهوة والحلى',
    offerTitleEn: 'Seasonal Coffee & Dessert Bundle',
    storeAr: 'محمصة نجد المختصة',
    storeEn: 'Najd Specialty Roastery',
    reasonAr: 'العرض منتهي الصلاحية',
    reasonEn: 'Offer has expired',
    detailsAr: 'طلب أرشفة العرض بعد انتهاء فترة الحملة الموسمية.',
    detailsEn: 'Request to archive offer after seasonal campaign end date.',
    reportedAt: '2026-12-06 14:15',
    status: 'reviewed',
  },
];

export const SAMPLE_BANNERS: AdminBannerItem[] = [
  {
    id: 'bn-1',
    order: 1,
    titleAr: 'مواقع مقترحة لك في الرياض',
    titleEn: 'Suggested Places in Riyadh',
    subtitleAr: 'حملة نهاية الأسبوع لأبرز عروض العاصمة',
    subtitleEn: 'Weekend spotlight for top Riyadh deals',
    cityAr: 'الرياض',
    cityEn: 'Riyadh',
    imageUrl: 'images/riyadh_skyline.jpg',
    active: true,
  },
  {
    id: 'bn-2',
    order: 2,
    titleAr: 'أسبوع القهوة المختصة',
    titleEn: 'Specialty Coffee Week',
    subtitleAr: 'خصومات حتى 35% في المحامص المشاركة',
    subtitleEn: 'Up to 35% off at participating roasteries',
    cityAr: 'الرياض',
    cityEn: 'Riyadh',
    imageUrl: 'images/offer_cafe.jpg',
    active: true,
  },
  {
    id: 'bn-3',
    order: 3,
    titleAr: 'أمسيات الطعام والضيافة',
    titleEn: 'Dining & Hospitality Evenings',
    subtitleAr: 'تجارب عشاء مختارة للعائلات والأصدقاء',
    subtitleEn: 'Curated dinner experiences for family and friends',
    cityAr: 'الرياض',
    cityEn: 'Riyadh',
    imageUrl: 'images/offer_dining.jpg',
    active: false,
  },
];
