import React, { useState } from 'react';
import { t, type Locale } from '../i18n/strings';
import { SAMPLE_STORES, type AdminStoreItem } from '../data/sampleData';
import {
  PreviewActionModal,
  StatusBadge,
  type BadgeTone,
} from '../components/UiPrimitives';

export const MerchantsPage: React.FC<{ locale: Locale }> = ({ locale }) => {
  const [selectedStore, setSelectedStore] = useState<AdminStoreItem>(
    SAMPLE_STORES[1], // Pending approval request highlighted first
  );
  const [previewAction, setPreviewAction] = useState<string | null>(null);

  const statusBadge = (status: AdminStoreItem['status']): { label: string; tone: BadgeTone } => {
    switch (status) {
      case 'approved':
        return { label: t(locale, 'معتمد', 'Approved'), tone: 'success' };
      case 'pending':
        return { label: t(locale, 'بانتظار الاعتماد', 'Pending Approval'), tone: 'warning' };
      case 'rejected':
        return { label: t(locale, 'مرفوض', 'Rejected'), tone: 'error' };
      case 'suspended':
        return { label: t(locale, 'موقوف', 'Suspended'), tone: 'error' };
    }
  };

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 18 }}>
      <div>
        <h1 style={{ margin: 0, fontSize: 24 }}>
          {t(locale, 'التجار والمتاجر', 'Merchants & Stores')}
        </h1>
        <p style={{ margin: '4px 0 0', color: 'var(--text-secondary)', fontSize: 13.5 }}>
          {t(
            locale,
            'مراجعة قائمة المتاجر وطلبات الاعتماد وتفاصيل كل متجر.',
            'Review the stores list, sample approval requests, and store details.',
          )}
        </p>
      </div>

      <div className="split-grid">
        <div className="card">
          <h2 style={{ margin: '0 0 12px', fontSize: 18 }}>
            {t(locale, 'قائمة المتاجر', 'Stores Directory')}
          </h2>
          <div className="table-scroll">
            <table className="winha-table">
              <thead>
                <tr>
                  <th>{t(locale, 'المتجر', 'Store')}</th>
                  <th>{t(locale, 'التصنيف', 'Category')}</th>
                  <th>{t(locale, 'الباقة', 'Plan')}</th>
                  <th>{t(locale, 'الحالة', 'Status')}</th>
                </tr>
              </thead>
              <tbody>
                {SAMPLE_STORES.map((store) => {
                  const badge = statusBadge(store.status);
                  const isSelected = store.id === selectedStore.id;
                  return (
                    <tr
                      key={store.id}
                      onClick={() => setSelectedStore(store)}
                      style={{
                        cursor: 'pointer',
                        background: isSelected ? 'rgba(205,186,147,0.18)' : undefined,
                      }}
                    >
                      <td>
                        <strong>{t(locale, store.nameAr, store.nameEn)}</strong>
                        <div style={{ fontSize: 12, color: 'var(--text-secondary)' }}>
                          {t(locale, store.cityAr, store.cityEn)}
                        </div>
                      </td>
                      <td>{t(locale, store.categoryAr, store.categoryEn)}</td>
                      <td>{t(locale, store.planNameAr, store.planNameEn)}</td>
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
          <div
            style={{
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'space-between',
              gap: 8,
              marginBottom: 12,
            }}
          >
            <h2 style={{ margin: 0, fontSize: 18 }}>
              {selectedStore.status === 'pending'
                ? t(locale, 'طلب اعتماد متجر', 'Sample Approval Request')
                : t(locale, 'تفاصيل المتجر', 'Store Details')}
            </h2>
            <StatusBadge
              label={statusBadge(selectedStore.status).label}
              tone={statusBadge(selectedStore.status).tone}
            />
          </div>

          <div style={{ display: 'flex', flexDirection: 'column', gap: 8, fontSize: 14 }}>
            <div>
              <strong>{t(locale, 'اسم المتجر:', 'Store Name:')}</strong>{' '}
              {t(locale, selectedStore.nameAr, selectedStore.nameEn)}
            </div>
            <div>
              <strong>{t(locale, 'المالك:', 'Owner:')}</strong>{' '}
              {t(locale, selectedStore.ownerAr, selectedStore.ownerEn)}
            </div>
            <div>
              <strong>{t(locale, 'التصنيف:', 'Category:')}</strong>{' '}
              {t(locale, selectedStore.categoryAr, selectedStore.categoryEn)}
            </div>
            <div>
              <strong>{t(locale, 'الموقع:', 'Location:')}</strong>{' '}
              {t(locale, selectedStore.cityAr, selectedStore.cityEn)}
            </div>
            <div>
              <strong>{t(locale, 'التواصل:', 'Contact:')}</strong>{' '}
              <span dir="ltr">{selectedStore.contact}</span>
            </div>
            <div>
              <strong>{t(locale, 'الرابط:', 'Link:')}</strong>{' '}
              <span dir="ltr">{selectedStore.link}</span>
            </div>
            <div>
              <strong>{t(locale, 'الباقة:', 'Plan:')}</strong>{' '}
              {t(locale, selectedStore.planNameAr, selectedStore.planNameEn)}
            </div>
          </div>

          <div
            style={{
              display: 'flex',
              gap: 8,
              flexWrap: 'wrap',
              marginTop: 18,
              paddingTop: 14,
              borderTop: '1px solid var(--border)',
            }}
          >
            <button
              type="button"
              className="btn btn-primary"
              onClick={() => setPreviewAction(t(locale, 'اعتماد المتجر', 'Approve'))}
            >
              {t(locale, 'اعتماد', 'Approve')}
            </button>
            <button
              type="button"
              className="btn btn-secondary"
              onClick={() => setPreviewAction(t(locale, 'رفض الطلب', 'Reject'))}
            >
              {t(locale, 'رفض', 'Reject')}
            </button>
            <button
              type="button"
              className="btn btn-secondary"
              onClick={() =>
                setPreviewAction(
                  t(locale, 'تعديل التصنيف والمحتوى', 'Edit Category & Content'),
                )
              }
            >
              {t(locale, 'إدارة التصنيف والمحتوى', 'Manage Category')}
            </button>
            <button
              type="button"
              className="btn btn-danger"
              onClick={() => setPreviewAction(t(locale, 'إيقاف المتجر', 'Suspend'))}
            >
              {t(locale, 'إيقاف', 'Suspend')}
            </button>
          </div>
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
