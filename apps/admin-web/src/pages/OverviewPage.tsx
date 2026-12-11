import React from 'react';
import { CreditCard, Store, Tag, Users } from 'lucide-react';
import { t, type Locale } from '../i18n/strings';
import {
  SAMPLE_OFFERS,
  SAMPLE_STORES,
  SAMPLE_SUBSCRIPTIONS,
} from '../data/sampleData';
import { StatusBadge } from '../components/UiPrimitives';

export const OverviewPage: React.FC<{ locale: Locale }> = ({ locale }) => {
  const kpis = [
    {
      label: t(locale, 'عدد المتاجر', 'Total Stores'),
      value: `${SAMPLE_STORES.length}`,
      note: t(locale, 'طلب اعتماد 1 معلق', '1 approval pending'),
      icon: Store,
    },
    {
      label: t(locale, 'العروض', 'Catalog Offers'),
      value: `${SAMPLE_OFFERS.length}`,
      note: t(locale, '2 عروض مميزة', '2 featured offers'),
      icon: Tag,
    },
    {
      label: t(locale, 'المستخدمين', 'Users'),
      value: '1,284',
      note: t(locale, 'عملاء وتجار مسجلون', 'Registered customers & merchants'),
      icon: Users,
    },
    {
      label: t(locale, 'الاشتراكات', 'Subscriptions'),
      value: `${SAMPLE_SUBSCRIPTIONS.length}`,
      note: t(locale, 'باقات 50 / 150 / 250 / 500 ر.س', 'SAR 50 / 150 / 250 / 500'),
      icon: CreditCard,
    },
  ];

  const activities = [
    {
      id: 'act-1',
      time: '10:25',
      titleAr: 'طلب انضمام متجر جديد: متجر أطياف العود',
      titleEn: 'New store approval request: Atyaf Oud Boutique',
      badgeAr: 'قيد المراجعة',
      badgeEn: 'Pending',
      tone: 'warning' as const,
    },
    {
      id: 'act-2',
      time: '09:40',
      titleAr: 'تفعيل عرض مميز: قهوة مثلجة + كرواسون فرنسي',
      titleEn: 'Featured offer published: Iced Latte + Croissant',
      badgeAr: 'نشط',
      badgeEn: 'Active',
      tone: 'success' as const,
    },
    {
      id: 'act-3',
      time: '08:15',
      titleAr: 'بلاغ عميل على عرض صيانة الجوالات',
      titleEn: 'Customer report submitted on mobile repair offer',
      badgeAr: 'بلاغ',
      badgeEn: 'Report',
      tone: 'error' as const,
    },
  ];

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 20 }}>
      <div>
        <h1 style={{ margin: 0, fontSize: 24 }}>
          {t(locale, 'نظرة عامة', 'Dashboard Overview')}
        </h1>
        <p style={{ margin: '4px 0 0', color: 'var(--text-secondary)', fontSize: 13.5 }}>
          {t(
            locale,
            'ملخص مؤشرات المتاجر والعروض والاشتراكات والبلاغات (بيانات معاينة ثابتة).',
            'Sample metrics summary for stores, offers, subscriptions, and reports (static preview data).',
          )}
        </p>
      </div>

      <div className="kpi-grid">
        {kpis.map((kpi) => {
          const Icon = kpi.icon;
          return (
            <div key={kpi.label} className="card">
              <div
                style={{
                  display: 'flex',
                  alignItems: 'center',
                  justifyContent: 'space-between',
                  marginBottom: 10,
                }}
              >
                <span style={{ fontSize: 13.5, color: 'var(--text-secondary)', fontWeight: 700 }}>
                  {kpi.label}
                </span>
                <Icon size={20} color="var(--primary)" />
              </div>
              <div style={{ fontSize: 30, fontWeight: 800, lineHeight: 1.1 }}>
                {kpi.value}
              </div>
              <div style={{ fontSize: 12.5, color: 'var(--text-secondary)', marginTop: 6 }}>
                {kpi.note}
              </div>
            </div>
          );
        })}
      </div>

      <div className="card">
        <h2 style={{ margin: '0 0 14px', fontSize: 18 }}>
          {t(locale, 'النشاط الأخير (معاينة)', 'Recent Activity (Sample)')}
        </h2>
        <div className="table-scroll">
          <table className="winha-table">
            <thead>
              <tr>
                <th>{t(locale, 'الوقت', 'Time')}</th>
                <th>{t(locale, 'الحدث', 'Activity')}</th>
                <th>{t(locale, 'الحالة', 'Status')}</th>
              </tr>
            </thead>
            <tbody>
              {activities.map((a) => (
                <tr key={a.id}>
                  <td>{a.time}</td>
                  <td>{t(locale, a.titleAr, a.titleEn)}</td>
                  <td>
                    <StatusBadge
                      label={t(locale, a.badgeAr, a.badgeEn)}
                      tone={a.tone}
                    />
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
};
