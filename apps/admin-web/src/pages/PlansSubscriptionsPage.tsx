import React, { useState } from 'react';
import { t, type Locale } from '../i18n/strings';
import {
  SAMPLE_PLANS,
  SAMPLE_SUBSCRIPTIONS,
  type AdminPlanItem,
  type AdminSubscriptionItem,
} from '../data/sampleData';
import {
  PreviewActionModal,
  StatusBadge,
  type BadgeTone,
} from '../components/UiPrimitives';

export const PlansSubscriptionsPage: React.FC<{ locale: Locale }> = ({ locale }) => {
  const [selectedPlan, setSelectedPlan] = useState<AdminPlanItem>(SAMPLE_PLANS[1]);
  const [draftPrice, setDraftPrice] = useState(String(SAMPLE_PLANS[1].monthlySar));
  const [draftDuration, setDraftDuration] = useState('30');
  const [draftActiveLimit, setDraftActiveLimit] = useState(
    String(SAMPLE_PLANS[1].activeLimit),
  );
  const [draftFeaturedLimit, setDraftFeaturedLimit] = useState(
    String(SAMPLE_PLANS[1].featuredLimit),
  );
  const [draftBenefits, setDraftBenefits] = useState(
    SAMPLE_PLANS[1].benefitsAr.join('\n'),
  );
  const [previewAction, setPreviewAction] = useState<string | null>(null);

  const selectPlan = (plan: AdminPlanItem) => {
    setSelectedPlan(plan);
    setDraftPrice(String(plan.monthlySar));
    setDraftDuration('30');
    setDraftActiveLimit(String(plan.activeLimit));
    setDraftFeaturedLimit(String(plan.featuredLimit));
    setDraftBenefits(
      (locale === 'ar' ? plan.benefitsAr : plan.benefitsEn).join('\n'),
    );
  };

  const subBadge = (
    status: AdminSubscriptionItem['status'],
  ): { label: string; tone: BadgeTone } => {
    switch (status) {
      case 'active':
        return { label: t(locale, 'نشط', 'Active'), tone: 'success' };
      case 'expiring':
        return { label: t(locale, 'ينتهي قريباً', 'Expiring Soon'), tone: 'warning' };
      case 'pending':
        return { label: t(locale, 'بانتظار التفعيل', 'Pending'), tone: 'info' };
    }
  };

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 18 }}>
      <div>
        <h1 style={{ margin: 0, fontSize: 24 }}>
          {t(locale, 'الباقات والاشتراكات', 'Plans & Subscriptions')}
        </h1>
        <p style={{ margin: '4px 0 0', color: 'var(--text-secondary)', fontSize: 13.5 }}>
          {t(
            locale,
            'باقات التجار (150 / 250 / 500 ر.س)، نموذج المعاينة، وجدول اشتراكات المتاجر.',
            'Merchant plans (SAR 150 / 250 / 500), visual editor form, and merchant subscriptions.',
          )}
        </p>
      </div>

      <div className="split-grid">
        <div className="card">
          <h2 style={{ margin: '0 0 12px', fontSize: 18 }}>
            {t(locale, 'قائمة الباقات', 'Plans List')}
          </h2>
          <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
            {SAMPLE_PLANS.map((plan) => {
              const isSelected = plan.id === selectedPlan.id;
              return (
                <div
                  key={plan.id}
                  onClick={() => selectPlan(plan)}
                  style={{
                    cursor: 'pointer',
                    padding: 14,
                    borderRadius: 'var(--radius-md)',
                    border: `2px solid ${isSelected ? 'var(--primary)' : 'var(--border)'}`,
                    background: isSelected ? 'rgba(205,186,147,0.14)' : 'transparent',
                  }}
                >
                  <div
                    style={{
                      display: 'flex',
                      justifyContent: 'space-between',
                      alignItems: 'center',
                      gap: 8,
                    }}
                  >
                    <strong>{t(locale, plan.nameAr, plan.nameEn)}</strong>
                    <StatusBadge
                      label={`SAR ${plan.monthlySar} / ${t(locale, 'شهر', 'mo')}`}
                      tone="neutral"
                    />
                  </div>
                  <div style={{ fontSize: 13, color: 'var(--text-secondary)', marginTop: 6 }}>
                    {t(
                      locale,
                      `السنوي: ${plan.annualSar} ر.س • حد العروض النشطة: ${plan.activeLimit} • المميزة: ${plan.featuredLimit}`,
                      `Annual: SAR ${plan.annualSar} • Active limit: ${plan.activeLimit} • Featured: ${plan.featuredLimit}`,
                    )}
                  </div>
                </div>
              );
            })}
          </div>
        </div>

        <div className="card">
          <h2 style={{ margin: '0 0 12px', fontSize: 18 }}>
            {t(locale, 'تفاصيل وتعديل الباقة (معاينة)', 'Plan Detail & Visual Form')}
          </h2>
          <div className="field-group">
            <label className="field-label">
              {t(locale, 'السعر الشهري (ر.س)', 'Monthly Price (SAR)')}
            </label>
            <input
              className="input"
              value={draftPrice}
              onChange={(e) => setDraftPrice(e.target.value)}
            />
          </div>
          <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr 1fr', gap: 10 }}>
            <div className="field-group">
              <label className="field-label">{t(locale, 'المدة (يوم)', 'Duration (days)')}</label>
              <input
                className="input"
                value={draftDuration}
                onChange={(e) => setDraftDuration(e.target.value)}
              />
            </div>
            <div className="field-group">
              <label className="field-label">{t(locale, 'حد النشطة', 'Active Limit')}</label>
              <input
                className="input"
                value={draftActiveLimit}
                onChange={(e) => setDraftActiveLimit(e.target.value)}
              />
            </div>
            <div className="field-group">
              <label className="field-label">{t(locale, 'حد المميزة', 'Featured Limit')}</label>
              <input
                className="input"
                value={draftFeaturedLimit}
                onChange={(e) => setDraftFeaturedLimit(e.target.value)}
              />
            </div>
          </div>
          <div className="field-group">
            <label className="field-label">{t(locale, 'المزايا', 'Benefits')}</label>
            <textarea
              className="input"
              rows={3}
              value={draftBenefits}
              onChange={(e) => setDraftBenefits(e.target.value)}
            />
          </div>
          <button
            type="button"
            className="btn btn-primary"
            onClick={() => setPreviewAction(t(locale, 'حفظ الباقة', 'Save Plan Changes'))}
          >
            {t(locale, 'معاينة حفظ الباقة', 'Preview Save Plan')}
          </button>
        </div>
      </div>

      <div className="card">
        <h2 style={{ margin: '0 0 12px', fontSize: 18 }}>
          {t(locale, 'اشتراكات التجار', 'Merchant Subscriptions')}
        </h2>
        <div className="table-scroll">
          <table className="winha-table">
            <thead>
              <tr>
                <th>{t(locale, 'المتجر', 'Store')}</th>
                <th>{t(locale, 'الباقة', 'Plan')}</th>
                <th>{t(locale, 'الدورة', 'Cycle')}</th>
                <th>{t(locale, 'المبلغ', 'Amount')}</th>
                <th>{t(locale, 'تاريخ التجديد', 'Renewal Date')}</th>
                <th>{t(locale, 'الحالة', 'Status')}</th>
                <th>{t(locale, 'إجراء', 'Action')}</th>
              </tr>
            </thead>
            <tbody>
              {SAMPLE_SUBSCRIPTIONS.map((sub) => {
                const badge = subBadge(sub.status);
                return (
                  <tr key={sub.id}>
                    <td>{t(locale, sub.storeAr, sub.storeEn)}</td>
                    <td>{t(locale, sub.planAr, sub.planEn)}</td>
                    <td>{t(locale, sub.billingCycleAr, sub.billingCycleEn)}</td>
                    <td>{`SAR ${sub.amountSar}`}</td>
                    <td dir="ltr">{sub.renewalDate}</td>
                    <td>
                      <StatusBadge label={badge.label} tone={badge.tone} />
                    </td>
                    <td>
                      <button
                        type="button"
                        className="btn btn-secondary"
                        style={{ padding: '5px 10px', fontSize: 12 }}
                        onClick={() =>
                          setPreviewAction(
                            t(
                              locale,
                              `تحديث اشتراك: ${sub.storeAr}`,
                              `Update Subscription: ${sub.storeEn}`,
                            ),
                          )
                        }
                      >
                        {t(locale, 'تعديل الحالة', 'Manage Status')}
                      </button>
                    </td>
                  </tr>
                );
              })}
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
