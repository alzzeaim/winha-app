import React, { useState } from 'react';
import { ArrowDown, ArrowUp } from 'lucide-react';
import { useAuth } from '../auth/authContext';
import { ADMIN_STRINGS, t, type Locale, type ThemeMode } from '../i18n/strings';
import {
  SAMPLE_BANNERS,
  SAMPLE_REPORTS,
  type AdminReportItem,
} from '../data/sampleData';
import { PreviewActionModal, StatusBadge } from '../components/UiPrimitives';

export const ReportsPage: React.FC<{ locale: Locale }> = ({ locale }) => {
  const [selectedReport, setSelectedReport] = useState<AdminReportItem>(
    SAMPLE_REPORTS[0],
  );
  const [previewAction, setPreviewAction] = useState<string | null>(null);

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 18 }}>
      <div>
        <h1 style={{ margin: 0, fontSize: 24 }}>{t(locale, 'البلاغات', 'Reports')}</h1>
        <p style={{ margin: '4px 0 0', color: 'var(--text-secondary)', fontSize: 13.5 }}>
          {t(
            locale,
            'بلاغات العملاء مع الأسباب والتفاصيل للمراجعة.',
            'Sample customer reports with reasons and details.',
          )}
        </p>
      </div>

      <div className="split-grid">
        <div className="card">
          <div className="table-scroll">
            <table className="winha-table">
              <thead>
                <tr>
                  <th>{t(locale, 'العرض', 'Offer')}</th>
                  <th>{t(locale, 'السبب', 'Reason')}</th>
                  <th>{t(locale, 'التاريخ', 'Date')}</th>
                  <th>{t(locale, 'الحالة', 'Status')}</th>
                </tr>
              </thead>
              <tbody>
                {SAMPLE_REPORTS.map((rep) => (
                  <tr
                    key={rep.id}
                    onClick={() => setSelectedReport(rep)}
                    style={{
                      cursor: 'pointer',
                      background:
                        rep.id === selectedReport.id
                          ? 'rgba(205,186,147,0.18)'
                          : undefined,
                    }}
                  >
                    <td>
                      <strong>{t(locale, rep.offerTitleAr, rep.offerTitleEn)}</strong>
                      <div style={{ fontSize: 12, color: 'var(--text-secondary)' }}>
                        {t(locale, rep.storeAr, rep.storeEn)}
                      </div>
                    </td>
                    <td>{t(locale, rep.reasonAr, rep.reasonEn)}</td>
                    <td dir="ltr">{rep.reportedAt}</td>
                    <td>
                      <StatusBadge
                        label={
                          rep.status === 'open'
                            ? t(locale, 'مفتوح', 'Open')
                            : t(locale, 'تمت المراجعة', 'Reviewed')
                        }
                        tone={rep.status === 'open' ? 'error' : 'success'}
                      />
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>

        <div className="card">
          <h2 style={{ margin: '0 0 10px', fontSize: 18 }}>
            {t(locale, 'تفاصيل البلاغ', 'Report Details')}
          </h2>
          <p style={{ margin: '0 0 8px' }}>
            <strong>{t(locale, 'السبب:', 'Reason:')}</strong>{' '}
            {t(locale, selectedReport.reasonAr, selectedReport.reasonEn)}
          </p>
          <p style={{ margin: '0 0 14px', color: 'var(--text-secondary)' }}>
            {t(locale, selectedReport.detailsAr, selectedReport.detailsEn)}
          </p>
          <button
            type="button"
            className="btn btn-primary"
            onClick={() => setPreviewAction(t(locale, 'إغلاق البلاغ', 'Resolve Report'))}
          >
            {t(locale, 'معاينة معالجة البلاغ', 'Preview Resolve Report')}
          </button>
        </div>
      </div>

      <PreviewActionModal
        locale={locale}
        actionTitle={previewAction}
        onClose={() => setPreviewAction(null)}
      />
    </div>
  );
};

export const BannersPage: React.FC<{ locale: Locale }> = ({ locale }) => {
  const [banners, setBanners] = useState(SAMPLE_BANNERS);
  const [previewAction, setPreviewAction] = useState<string | null>(null);

  const moveBanner = (index: number, delta: -1 | 1) => {
    const nextIndex = index + delta;
    if (nextIndex < 0 || nextIndex >= banners.length) return;
    const copy = [...banners];
    const [item] = copy.splice(index, 1);
    copy.splice(nextIndex, 0, item);
    setBanners(copy.map((b, i) => ({ ...b, order: i + 1 })));
  };

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 18 }}>
      <div
        style={{
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'space-between',
          gap: 12,
          flexWrap: 'wrap',
        }}
      >
        <div>
          <h1 style={{ margin: 0, fontSize: 24 }}>
            {t(locale, 'بنرات وينها', 'Winha Banners')}
          </h1>
          <p style={{ margin: '4px 0 0', color: 'var(--text-secondary)', fontSize: 13.5 }}>
            {t(
              locale,
              'عرض وترتيب ومعاينة البنرات الإعلانية في الواجهة الرئيسية.',
              'List, order locally for preview, and inspect Winha home banners.',
            )}
          </p>
        </div>
        <button
          type="button"
          className="btn btn-primary"
          onClick={() => setPreviewAction(t(locale, 'نشر ترتيب البنرات', 'Publish Banner Order'))}
        >
          {t(locale, 'معاينة حفظ الترتيب', 'Preview Save Order')}
        </button>
      </div>

      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(290px, 1fr))', gap: 16 }}>
        {banners.map((banner, idx) => (
          <div key={banner.id} className="card" style={{ padding: 0, overflow: 'hidden' }}>
            <img
              src={banner.imageUrl}
              alt={t(locale, banner.titleAr, banner.titleEn)}
              style={{ width: '100%', height: 160, objectFit: 'cover', display: 'block' }}
            />
            <div style={{ padding: 16 }}>
              <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
                <StatusBadge
                  label={`${t(locale, 'الترتيب', 'Order')} #${banner.order}`}
                  tone="neutral"
                />
                <StatusBadge
                  label={
                    banner.active
                      ? t(locale, 'مفعل', 'Active')
                      : t(locale, 'مسودة', 'Draft')
                  }
                  tone={banner.active ? 'success' : 'warning'}
                />
              </div>
              <strong style={{ fontSize: 16 }}>
                {t(locale, banner.titleAr, banner.titleEn)}
              </strong>
              <p style={{ margin: '4px 0 12px', fontSize: 13, color: 'var(--text-secondary)' }}>
                {t(locale, banner.subtitleAr, banner.subtitleEn)}
              </p>
              <div style={{ display: 'flex', gap: 8 }}>
                <button
                  type="button"
                  className="btn btn-secondary"
                  onClick={() => moveBanner(idx, -1)}
                  disabled={idx === 0}
                >
                  <ArrowUp size={15} />
                  {t(locale, 'تقديم', 'Move Up')}
                </button>
                <button
                  type="button"
                  className="btn btn-secondary"
                  onClick={() => moveBanner(idx, 1)}
                  disabled={idx === banners.length - 1}
                >
                  <ArrowDown size={15} />
                  {t(locale, 'تأخير', 'Move Down')}
                </button>
              </div>
            </div>
          </div>
        ))}
      </div>

      <PreviewActionModal
        locale={locale}
        actionTitle={previewAction}
        onClose={() => setPreviewAction(null)}
      />
    </div>
  );
};

export const SettingsPage: React.FC<{
  locale: Locale;
  onToggleLocale: () => void;
  theme: ThemeMode;
  onToggleTheme: () => void;
}> = ({ locale, onToggleLocale, theme, onToggleTheme }) => {
  const { session, signOut, expireSessionForCheck } = useAuth();

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 18 }}>
      <div>
        <h1 style={{ margin: 0, fontSize: 24 }}>
          {t(locale, 'الإعدادات وحساب المشرف', 'Settings & Admin Account')}
        </h1>
      </div>

      <div className="split-grid">
        <div className="card">
          <h2 style={{ margin: '0 0 12px', fontSize: 18 }}>
            {t(locale, 'إعدادات الواجهة', 'Dashboard Preferences')}
          </h2>
          <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
              <div>
                <strong>{t(locale, 'لغة لوحة التحكم واتجاهها', 'Dashboard Language & Direction')}</strong>
                <div style={{ fontSize: 13, color: 'var(--text-secondary)' }}>
                  {locale === 'ar'
                    ? t(locale, 'العربية (RTL — القائمة على اليمين)', 'Arabic (RTL — Right Sidebar)')
                    : t(locale, 'الإنجليزية (LTR — القائمة على اليسار)', 'English (LTR — Left Sidebar)')}
                </div>
              </div>
              <button type="button" className="btn btn-secondary" onClick={onToggleLocale}>
                {locale === 'ar' ? 'Switch to EN (LTR)' : 'التبديل للعربية (RTL)'}
              </button>
            </div>

            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
              <div>
                <strong>{t(locale, 'المظهر', 'Appearance')}</strong>
                <div style={{ fontSize: 13, color: 'var(--text-secondary)' }}>
                  {theme === 'dark'
                    ? t(locale, 'الوضع الداكن (Deep Olive)', 'Dark Mode (Deep Olive)')
                    : t(locale, 'الوضع الفاتح (Warm Cream)', 'Light Mode (Warm Cream)')}
                </div>
              </div>
              <button type="button" className="btn btn-secondary" onClick={onToggleTheme}>
                {theme === 'dark'
                  ? t(locale, 'تفعيل الفاتح', 'Use Light')
                  : t(locale, 'تفعيل الداكن', 'Use Dark')}
              </button>
            </div>
          </div>
        </div>

        <div className="card">
          <h2 style={{ margin: '0 0 12px', fontSize: 18 }}>
            {t(locale, 'حساب المشرف والجلسة', 'Admin Account & Session')}
          </h2>
          <p style={{ margin: '0 0 6px' }}>
            <strong>{t(locale, 'الاسم:', 'Name:')}</strong>{' '}
            {session ? t(locale, session.nameAr, session.nameEn) : '-'}
          </p>
          <p style={{ margin: '0 0 16px' }}>
            <strong>{t(locale, 'البريد:', 'Email:')}</strong>{' '}
            <span dir="ltr">{session?.email}</span>
          </p>
          <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap' }}>
            <button
              type="button"
              className="btn btn-secondary"
              onClick={expireSessionForCheck}
              data-testid="admin-expire-session-btn"
            >
              {t(locale, 'اختبار انتهاء الجلسة', 'Test Session Expiry')}
            </button>
            <button
              type="button"
              className="btn btn-danger"
              onClick={signOut}
              data-testid="admin-settings-signout-btn"
            >
              {t(locale, ADMIN_STRINGS.signOut.ar, ADMIN_STRINGS.signOut.en)}
            </button>
          </div>
        </div>
      </div>
    </div>
  );
};
