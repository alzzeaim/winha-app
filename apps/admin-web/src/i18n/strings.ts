export type Locale = 'ar' | 'en';
export type ThemeMode = 'light' | 'dark';

export function t(locale: Locale, ar: string, en: string): string {
  return locale === 'ar' ? ar : en;
}

export const ADMIN_STRINGS = {
  brandName: { ar: 'وينها', en: 'Winha' },
  dashboardTitle: { ar: 'لوحة تحكم المشرف', en: 'Winha Admin Dashboard' },
  previewMode: { ar: 'وضع المعاينة', en: 'Preview Mode' },
  previewBanner: {
    ar: 'وضع المعاينة التجريبي: تسجيل دخول المشرف يعمل محلياً، وجميع قرارات الإدارة للعرض فقط.',
    en: 'Preview Mode: Admin sign-in runs locally; all operational actions are preview-only.',
  },
  previewDialogTitle: { ar: 'معاينة فقط', en: 'Preview Only' },
  previewDialogBody: {
    ar: 'هذا الإجراء للعرض فقط في المرحلة الحالية ولا يرسل أو يعدّل أي بيانات تشغيلية.',
    en: 'This action is preview-only in the current phase and does not save or send operational requests.',
  },
  close: { ar: 'إغلاق', en: 'Close' },
  signIn: { ar: 'تسجيل الدخول', en: 'Sign In' },
  signOut: { ar: 'تسجيل الخروج', en: 'Sign Out' },
};
