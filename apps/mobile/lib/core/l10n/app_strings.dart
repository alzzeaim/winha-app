import 'package:flutter/material.dart';

/// Manages local preview state for locale (Arabic RTL default / English LTR)
/// and theme mode (Light / Dark).
class AppPreferencesController extends ChangeNotifier {
  Locale _locale = const Locale('ar');
  ThemeMode _themeMode = ThemeMode.light;

  Locale get locale => _locale;
  ThemeMode get themeMode => _themeMode;
  bool get isArabic => _locale.languageCode == 'ar';
  bool get isDark => _themeMode == ThemeMode.dark;

  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
  }

  void toggleLocale() {
    setLocale(isArabic ? const Locale('en') : const Locale('ar'));
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void toggleThemeMode() {
    setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
  }
}

/// Bilingual UI strings (Arabic default + English).
class WinhaStrings {
  final bool isArabic;
  const WinhaStrings(this.isArabic);

  static WinhaStrings of(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    return WinhaStrings(code == 'ar');
  }

  String t(String ar, String en) => isArabic ? ar : en;

  String get brandName => t('وينها', 'Winha');
  String get tagline => t(
        'وينها — العروض أقرب مما تتوقع',
        'Winha — Offers closer than you expect',
      );
  String get taglineSubtitle =>
      t('عروض المتاجر والمقاهي والخدمات في مدينتك', 'Local offers from stores, cafes, and services near you');
  String get getStarted => t('ابدأ الآن', 'Get Started');

  String get previewModeLabel => t('وضع المعاينة', 'Preview Mode');
  String get previewModeBanner => t(
    'وضع المعاينة التجريبي: تسجيل الدخول يعمل محلياً، وبقية الإجراءات للعرض فقط.',
    'Preview Mode: Sign-in runs locally; all business actions are preview-only.',
  );

  String get signInTitle => t('تسجيل الدخول', 'Sign In');
  String get signInSubtitle => t(
    'ادخل بحساب العميل أو التاجر للمعاينة',
    'Sign in with a customer or merchant preview account',
  );
  String get emailLabel => t('البريد الإلكتروني', 'Email');
  String get passwordLabel => t('كلمة المرور', 'Password');
  String get signInButton => t('دخول', 'Sign In');
  String get continueAsGuest => t('المتابعة كزائر', 'Continue as Guest');
  String get forgotPassword => t('نسيت كلمة المرور؟', 'Forgot password?');
  String get createAccount => t('إنشاء حساب جديد', 'Create new account');
  String get demoQuickFillTitle => t('حسابات المعاينة التجريبية', 'Demo Preview Accounts');
  String get useCustomerDemo => t('تعبئة حساب العميل', 'Fill Customer Demo');
  String get useMerchantDemo => t('تعبئة حساب التاجر', 'Fill Merchant Demo');
  String get signOut => t('تسجيل الخروج', 'Sign Out');
  String get simulateSessionExpiry => t('اختبار انتهاء الجلسة', 'Test Session Expiry');
  String get sessionExpiredError => t(
    'انتهت صلاحية الجلسة. يرجى تسجيل الدخول مجدداً.',
    'Your session has expired. Please sign in again.',
  );

  // Validation & Auth errors
  String get emailRequired => t('يرجى إدخال البريد الإلكتروني', 'Please enter your email');
  String get emailInvalid => t('صيغة البريد الإلكتروني غير صحيحة', 'Please enter a valid email address');
  String get passwordRequired => t('يرجى إدخال كلمة المرور', 'Please enter your password');
  String get passwordTooShort => t('كلمة المرور يجب أن تكون 6 أحرف على الأقل', 'Password must be at least 6 characters');
  String get invalidCredentials => t(
    'بيانات الدخول غير صحيحة. تحقق من البريد وكلمة المرور.',
    'Invalid credentials. Please check your email and password.',
  );
  String get adminUseWebOnly => t(
    'حساب المشرف مخصص للوحة تحكم الويب فقط.',
    'Admin accounts must sign in through the web admin dashboard.',
  );

  // Navigation tabs
  String get navHome => t('الرئيسية', 'Home');
  String get navCategories => t('التصنيفات', 'Categories');
  String get navFavorites => t('المفضلة', 'Favorites');
  String get navAccount => t('حسابي', 'Account');

  String get navMerchantHome => t('الرئيسية', 'Home');
  String get navMerchantOffers => t('عروضي', 'My Offers');
  String get navMerchantPlans => t('الباقات', 'Plans');
  String get navMerchantStore => t('المتجر', 'Store');

  // Preview dialog
  String get previewActionTitle => t('معاينة فقط', 'Preview Only');
  String get previewActionBody => t(
    'هذا الإجراء للعرض فقط في المرحلة الحالية ولا يرسل أو يحفظ أي بيانات تشغيلية.',
    'This action is preview-only in the current phase and does not save or send operational requests.',
  );
  String get close => t('إغلاق', 'Close');
}
