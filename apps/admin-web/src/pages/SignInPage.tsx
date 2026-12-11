import React, { useState } from 'react';
import { Eye, EyeOff, Languages, Lock, Mail, Moon, Sun } from 'lucide-react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../auth/authContext';
import { ADMIN_STRINGS, t, type Locale, type ThemeMode } from '../i18n/strings';
import { PreviewBanner, WinhaPinMark } from '../components/UiPrimitives';

interface SignInPageProps {
  locale: Locale;
  onToggleLocale: () => void;
  theme: ThemeMode;
  onToggleTheme: () => void;
}

export const SignInPage: React.FC<SignInPageProps> = ({
  locale,
  onToggleLocale,
  theme,
  onToggleTheme,
}) => {
  const { signIn, isLoading, errorMessage, clearError, isDemoMode } = useAuth();
  const navigate = useNavigate();

  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showPassword, setShowPassword] = useState(false);
  const [validationError, setValidationError] = useState<string | null>(null);

  const authErr = errorMessage(locale);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    clearError();
    setValidationError(null);

    const trimmed = email.trim();
    if (!trimmed) {
      setValidationError(
        t(locale, 'يرجى إدخال البريد الإلكتروني', 'Please enter your email address'),
      );
      return;
    }
    if (!trimmed.includes('@') || !trimmed.includes('.')) {
      setValidationError(
        t(locale, 'صيغة البريد الإلكتروني غير صحيحة', 'Please enter a valid email address'),
      );
      return;
    }
    if (!password || password.length < 6) {
      setValidationError(
        t(
          locale,
          'كلمة المرور يجب أن تكون 6 أحرف على الأقل',
          'Password must be at least 6 characters',
        ),
      );
      return;
    }

    const ok = await signIn(trimmed, password);
    if (ok) {
      navigate('/', { replace: true });
    }
  };

  return (
    <div
      style={{
        minHeight: '100vh',
        display: 'flex',
        flexDirection: 'column',
        justifyContent: 'space-between',
        padding: 24,
        background:
          theme === 'dark'
            ? 'radial-gradient(circle at top, #3B3E1D 0%, #222613 60%)'
            : 'radial-gradient(circle at top, #FAF5E9 0%, #EFE3CE 65%)',
      }}
    >
      <div style={{ display: 'flex', justifyContent: 'flex-end', gap: 8 }}>
        <button type="button" className="btn-icon" onClick={onToggleLocale}>
          <Languages size={16} />
          <span>{locale === 'ar' ? 'English' : 'العربية'}</span>
        </button>
        <button type="button" className="btn-icon" onClick={onToggleTheme}>
          {theme === 'dark' ? <Sun size={16} /> : <Moon size={16} />}
        </button>
      </div>

      <div style={{ maxWidth: 440, width: '100%', margin: '24px auto' }}>
        <div
          style={{
            display: 'flex',
            flexDirection: 'column',
            alignItems: 'center',
            marginBottom: 18,
          }}
        >
          <WinhaPinMark
            size={54}
            color={theme === 'dark' ? '#CDBA93' : '#3B3E1D'}
          />
          <h1 style={{ margin: '6px 0 2px', fontSize: 28 }}>
            {t(locale, ADMIN_STRINGS.brandName.ar, ADMIN_STRINGS.brandName.en)}
          </h1>
          <p style={{ margin: 0, color: 'var(--text-secondary)', fontSize: 14 }}>
            {t(locale, ADMIN_STRINGS.dashboardTitle.ar, ADMIN_STRINGS.dashboardTitle.en)}
          </p>
        </div>

        {isDemoMode && (
          <div style={{ marginBottom: 14 }}>
            <PreviewBanner locale={locale} />
          </div>
        )}

        <div className="card">
          <h2 style={{ margin: '0 0 4px', fontSize: 20 }}>
            {t(locale, 'تسجيل دخول المشرف', 'Admin Sign In')}
          </h2>
          <p style={{ margin: '0 0 18px', color: 'var(--text-secondary)', fontSize: 13 }}>
            {t(
              locale,
              'أدخل بيانات حساب المشرف للوصول إلى لوحة إدارة وينها.',
              'Enter your administrator credentials to access the Winha dashboard.',
            )}
          </p>

          {(validationError || authErr) && (
            <div
              data-testid="admin-login-error"
              style={{
                padding: '10px 12px',
                borderRadius: 'var(--radius-sm)',
                background: 'var(--error-bg)',
                color: 'var(--error-fg)',
                border: '1px solid var(--error-fg)',
                fontSize: 13,
                fontWeight: 700,
                marginBottom: 14,
              }}
            >
              {validationError || authErr}
            </div>
          )}

          <form onSubmit={handleSubmit} noValidate>
            <div className="field-group">
              <label className="field-label" htmlFor="admin-email">
                {t(locale, 'البريد الإلكتروني', 'Email')}
              </label>
              <div style={{ position: 'relative' }}>
                <Mail
                  size={16}
                  style={{
                    position: 'absolute',
                    top: 13,
                    insetInlineStart: 12,
                    color: 'var(--text-secondary)',
                  }}
                />
                <input
                  id="admin-email"
                  type="email"
                  dir="ltr"
                  className="input"
                  style={{ paddingInlineStart: 36 }}
                  placeholder="admin@winha.demo"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                />
              </div>
            </div>

            <div className="field-group">
              <label className="field-label" htmlFor="admin-password">
                {t(locale, 'كلمة المرور', 'Password')}
              </label>
              <div style={{ position: 'relative' }}>
                <Lock
                  size={16}
                  style={{
                    position: 'absolute',
                    top: 13,
                    insetInlineStart: 12,
                    color: 'var(--text-secondary)',
                  }}
                />
                <input
                  id="admin-password"
                  type={showPassword ? 'text' : 'password'}
                  dir="ltr"
                  className="input"
                  style={{ paddingInlineStart: 36, paddingInlineEnd: 40 }}
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                />
                <button
                  type="button"
                  onClick={() => setShowPassword((v) => !v)}
                  aria-label={t(locale, 'إظهار/إخفاء كلمة المرور', 'Toggle password visibility')}
                  style={{
                    position: 'absolute',
                    top: 8,
                    insetInlineEnd: 8,
                    background: 'transparent',
                    border: 'none',
                    cursor: 'pointer',
                    color: 'var(--text-secondary)',
                    padding: 4,
                  }}
                >
                  {showPassword ? <EyeOff size={17} /> : <Eye size={17} />}
                </button>
              </div>
            </div>

            <button
              type="submit"
              className="btn btn-primary"
              style={{ width: '100%', padding: '11px 16px', marginTop: 6 }}
              disabled={isLoading}
              data-testid="admin-login-submit"
            >
              {isLoading
                ? t(locale, 'جاري التحقق...', 'Signing in...')
                : t(locale, ADMIN_STRINGS.signIn.ar, ADMIN_STRINGS.signIn.en)}
            </button>
          </form>

          {isDemoMode && (
            <div
              style={{
                marginTop: 16,
                paddingTop: 14,
                borderTop: '1px solid var(--border)',
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'space-between',
                gap: 8,
                flexWrap: 'wrap',
              }}
            >
              <span style={{ fontSize: 12.5, color: 'var(--text-secondary)' }}>
                {t(locale, 'حساب معاينة المشرف:', 'Demo Admin Account:')}
              </span>
              <button
                type="button"
                className="btn btn-secondary"
                style={{ padding: '6px 12px', fontSize: 12.5 }}
                onClick={() => {
                  clearError();
                  setValidationError(null);
                  setEmail('admin@winha.demo');
                  setPassword('Winha123!');
                }}
                data-testid="fill-admin-demo"
              >
                {t(locale, 'تعبئة بيانات المشرف التجريبية', 'Fill Admin Demo')}
              </button>
            </div>
          )}
        </div>
      </div>

      <p
        style={{
          textAlign: 'center',
          fontSize: 12,
          color: 'var(--text-secondary)',
          margin: 0,
        }}
      >
        Winha Admin Preview • Cairo Typography • Olive & Sand Design Tokens
      </p>
    </div>
  );
};
