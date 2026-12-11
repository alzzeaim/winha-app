import React from 'react';
import { Eye, FlaskConical, X } from 'lucide-react';
import { ADMIN_STRINGS, t, type Locale } from '../i18n/strings';

export type BadgeTone = 'success' | 'warning' | 'error' | 'info' | 'neutral';

export const StatusBadge: React.FC<{
  label: string;
  tone: BadgeTone;
}> = ({ label, tone }) => (
  <span className={`badge badge-${tone}`}>{label}</span>
);

export const PreviewBanner: React.FC<{ locale: Locale }> = ({ locale }) => (
  <div className="preview-banner" role="status">
    <FlaskConical size={18} />
    <span>{t(locale, ADMIN_STRINGS.previewBanner.ar, ADMIN_STRINGS.previewBanner.en)}</span>
  </div>
);

export const WinhaPinMark: React.FC<{ size?: number; color?: string }> = ({
  size = 28,
  color = 'currentColor',
}) => (
  <svg
    width={size}
    height={size}
    viewBox="0 0 64 64"
    fill="none"
    aria-hidden="true"
  >
    <path
      d="M22 24V18C22 12.2 26.5 8 32 8C37.5 8 42 12.2 42 18V24"
      stroke={color}
      strokeWidth="4.6"
      strokeLinecap="round"
    />
    <path
      fillRule="evenodd"
      clipRule="evenodd"
      d="M14.5 22.5H49.5C51.3 22.5 52.6 23.8 52.8 25.6L55 50C55.3 53.3 52.7 56 49.4 56H14.6C11.3 56 8.7 53.3 9 50L11.2 25.6C11.4 23.8 12.7 22.5 14.5 22.5ZM32 28.6C27.2 28.6 23.4 32.4 23.4 37C23.4 42.1 32 50 32 50C32 50 40.6 42.1 40.6 37C40.6 32.4 36.8 28.6 32 28.6Z"
      fill={color}
    />
    <circle cx="32" cy="36.5" r="3.3" fill={color} />
  </svg>
);

export const PreviewActionModal: React.FC<{
  locale: Locale;
  actionTitle: string | null;
  onClose: () => void;
}> = ({ locale, actionTitle, onClose }) => {
  if (!actionTitle) return null;

  return (
    <div className="modal-backdrop" role="dialog" aria-modal="true">
      <div className="modal-panel">
        <div
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'space-between',
            marginBottom: 12,
          }}
        >
          <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
            <Eye size={20} />
            <strong style={{ fontSize: 18 }}>
              {t(locale, ADMIN_STRINGS.previewDialogTitle.ar, ADMIN_STRINGS.previewDialogTitle.en)}
              {`: ${actionTitle}`}
            </strong>
          </div>
          <button
            type="button"
            className="btn-icon"
            onClick={onClose}
            aria-label={t(locale, ADMIN_STRINGS.close.ar, ADMIN_STRINGS.close.en)}
          >
            <X size={16} />
          </button>
        </div>
        <p style={{ margin: '0 0 20px', color: 'var(--text-secondary)' }}>
          {t(locale, ADMIN_STRINGS.previewDialogBody.ar, ADMIN_STRINGS.previewDialogBody.en)}
        </p>
        <div style={{ display: 'flex', justifyContent: 'flex-end' }}>
          <button type="button" className="btn btn-primary" onClick={onClose}>
            {t(locale, ADMIN_STRINGS.close.ar, ADMIN_STRINGS.close.en)}
          </button>
        </div>
      </div>
    </div>
  );
};
