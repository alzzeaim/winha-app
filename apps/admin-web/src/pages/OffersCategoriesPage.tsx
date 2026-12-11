import React, { useState } from 'react';
import { t, type Locale } from '../i18n/strings';
import {
  SAMPLE_CATEGORIES,
  SAMPLE_OFFERS,
  type AdminOfferItem,
} from '../data/sampleData';
import {
  PreviewActionModal,
  StatusBadge,
  type BadgeTone,
} from '../components/UiPrimitives';

export const OffersCategoriesPage: React.FC<{ locale: Locale }> = ({ locale }) => {
  const [selectedOffer, setSelectedOffer] = useState<AdminOfferItem>(SAMPLE_OFFERS[0]);
  const [previewAction, setPreviewAction] = useState<string | null>(null);

  const offerBadge = (status: AdminOfferItem['status']): { label: string; tone: BadgeTone } => {
    switch (status) {
      case 'active':
        return { label: t(locale, 'نشط', 'Active'), tone: 'success' };
      case 'scheduled':
        return { label: t(locale, 'مجدول', 'Scheduled'), tone: 'info' };
      case 'draft':
        return { label: t(locale, 'مسودة', 'Draft'), tone: 'neutral' };
      case 'expired':
        return { label: t(locale, 'منتهي', 'Expired'), tone: 'error' };
    }
  };

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 18 }}>
      <div>
        <h1 style={{ margin: 0, fontSize: 24 }}>
          {t(locale, 'العروض والتصنيفات', 'Offers & Categories')}
        </h1>
        <p style={{ margin: '4px 0 0', color: 'var(--text-secondary)', fontSize: 13.5 }}>
          {t(
            locale,
            'جدول العروض، تفاصيل العرض المختار، وأسماء التصنيفات بالعربية والإنجليزية.',
            'Offers preview table, selected offer detail, and bilingual category directory.',
          )}
        </p>
      </div>

      <div className="split-grid">
        <div className="card">
          <h2 style={{ margin: '0 0 12px', fontSize: 18 }}>
            {t(locale, 'قائمة العروض', 'Offers Table')}
          </h2>
          <div className="table-scroll">
            <table className="winha-table">
              <thead>
                <tr>
                  <th>{t(locale, 'العرض', 'Offer')}</th>
                  <th>{t(locale, 'المتجر', 'Store')}</th>
                  <th>{t(locale, 'السعر', 'Price')}</th>
                  <th>{t(locale, 'الحالة', 'Status')}</th>
                </tr>
              </thead>
              <tbody>
                {SAMPLE_OFFERS.map((offer) => {
                  const badge = offerBadge(offer.status);
                  const isSelected = offer.id === selectedOffer.id;
                  return (
                    <tr
                      key={offer.id}
                      onClick={() => setSelectedOffer(offer)}
                      style={{
                        cursor: 'pointer',
                        background: isSelected ? 'rgba(205,186,147,0.18)' : undefined,
                      }}
                    >
                      <td>
                        <strong>{t(locale, offer.titleAr, offer.titleEn)}</strong>
                        {offer.featured && (
                          <div style={{ marginTop: 4 }}>
                            <StatusBadge
                              label={t(locale, 'عرض مميز', 'Featured')}
                              tone="warning"
                            />
                          </div>
                        )}
                      </td>
                      <td>{t(locale, offer.storeAr, offer.storeEn)}</td>
                      <td>{`SAR ${offer.priceSar}`}</td>
                      <td>
                        <StatusBadge label={badge.label} tone={badge.tone} />
                      </td>
                    </tr>
                  );
                })}
              </tbody>
            </table>
          </div>
        </div>

        <div className="card">
          <h2 style={{ margin: '0 0 12px', fontSize: 18 }}>
            {t(locale, 'تفاصيل العرض', 'Offer Detail Preview')}
          </h2>
          <div style={{ display: 'flex', flexDirection: 'column', gap: 8, fontSize: 14 }}>
            <div>
              <strong>{t(locale, 'العنوان:', 'Title:')}</strong>{' '}
              {t(locale, selectedOffer.titleAr, selectedOffer.titleEn)}
            </div>
            <div>
              <strong>{t(locale, 'المتجر:', 'Store:')}</strong>{' '}
              {t(locale, selectedOffer.storeAr, selectedOffer.storeEn)}
            </div>
            <div>
              <strong>{t(locale, 'التصنيف:', 'Category:')}</strong>{' '}
              {t(locale, selectedOffer.categoryAr, selectedOffer.categoryEn)}
            </div>
            <div>
              <strong>{t(locale, 'الخصم / السعر:', 'Discount / Price:')}</strong>{' '}
              {t(locale, selectedOffer.discountLabelAr, selectedOffer.discountLabelEn)} • SAR{' '}
              {selectedOffer.priceSar}
            </div>
            <div>
              <strong>{t(locale, 'الفترة:', 'Period:')}</strong>{' '}
              {t(locale, selectedOffer.periodAr, selectedOffer.periodEn)}
            </div>
          </div>

          <div style={{ display: 'flex', gap: 8, marginTop: 16, flexWrap: 'wrap' }}>
            <button
              type="button"
              className="btn btn-primary"
              onClick={() =>
                setPreviewAction(t(locale, 'تحديث حالة العرض', 'Update Offer Status'))
              }
            >
              {t(locale, 'معاينة إجراء الإدارة', 'Preview Moderation')}
            </button>
            <button
              type="button"
              className="btn btn-danger"
              onClick={() =>
                setPreviewAction(t(locale, 'حذف العرض المخالف', 'Delete Violating Offer'))
              }
            >
              {t(locale, 'حذف المخالف', 'Delete Violating')}
            </button>
          </div>
        </div>
      </div>

      <div className="card">
        <div
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'space-between',
            gap: 12,
            marginBottom: 12,
            flexWrap: 'wrap',
          }}
        >
          <h2 style={{ margin: 0, fontSize: 18 }}>
            {t(locale, 'التصنيفات (عربي / إنجليزي)', 'Categories (Arabic & English)')}
          </h2>
          <button
            type="button"
            className="btn btn-secondary"
            onClick={() => setPreviewAction(t(locale, 'إضافة تصنيف جديد', 'Add Category'))}
          >
            {t(locale, 'إضافة تصنيف (معاينة)', 'Add Category (Preview)')}
          </button>
        </div>
        <div className="table-scroll">
          <table className="winha-table">
            <thead>
              <tr>
                <th>{t(locale, 'المعرف', 'ID')}</th>
                <th>{t(locale, 'الاسم بالعربية', 'Arabic Name')}</th>
                <th>{t(locale, 'الاسم بالإنجليزية', 'English Name')}</th>
                <th>{t(locale, 'العروض النشطة', 'Active Offers')}</th>
                <th>{t(locale, 'العروض المميزة', 'Featured Slots')}</th>
              </tr>
            </thead>
            <tbody>
              {SAMPLE_CATEGORIES.map((cat) => (
                <tr key={cat.id}>
                  <td>{cat.id}</td>
                  <td>{cat.nameAr}</td>
                  <td>{cat.nameEn}</td>
                  <td>{cat.activeOffers}</td>
                  <td>{cat.featuredCount}</td>
                </tr>
              ))}
            </tbody>
          </table>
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
