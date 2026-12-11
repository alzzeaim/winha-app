import React, { useEffect, useState } from 'react';
import { HashRouter, Navigate, Route, Routes } from 'react-router-dom';
import { AuthProvider } from './auth/auth';
import { useAuth } from './auth/authContext';
import { AdminLayout } from './components/Layout';
import type { Locale, ThemeMode } from './i18n/strings';
import { MerchantsPage } from './pages/MerchantsPage';
import { OffersCategoriesPage } from './pages/OffersCategoriesPage';
import { OverviewPage } from './pages/OverviewPage';
import { PlansSubscriptionsPage } from './pages/PlansSubscriptionsPage';
import {
  BannersPage,
  ReportsPage,
  SettingsPage,
} from './pages/ReportsBannersSettingsPages';
import { SignInPage } from './pages/SignInPage';

const RequireAdmin: React.FC<{ children: React.ReactElement }> = ({
  children,
}) => {
  const { isAuthenticatedAdmin } = useAuth();
  if (!isAuthenticatedAdmin) {
    return <Navigate to="/login" replace />;
  }
  return children;
};

const RedirectIfAuthed: React.FC<{ children: React.ReactElement }> = ({
  children,
}) => {
  const { isAuthenticatedAdmin } = useAuth();
  if (isAuthenticatedAdmin) {
    return <Navigate to="/" replace />;
  }
  return children;
};

function AppRoutes() {
  const [locale, setLocale] = useState<Locale>('ar');
  const [theme, setTheme] = useState<ThemeMode>('light');

  useEffect(() => {
    document.documentElement.lang = locale;
    document.documentElement.dir = locale === 'ar' ? 'rtl' : 'ltr';
  }, [locale]);

  useEffect(() => {
    document.documentElement.setAttribute('data-theme', theme);
  }, [theme]);

  const toggleLocale = () => setLocale((l) => (l === 'ar' ? 'en' : 'ar'));
  const toggleTheme = () => setTheme((m) => (m === 'light' ? 'dark' : 'light'));

  return (
    <Routes>
      <Route
        path="/login"
        element={
          <RedirectIfAuthed>
            <SignInPage
              locale={locale}
              onToggleLocale={toggleLocale}
              theme={theme}
              onToggleTheme={toggleTheme}
            />
          </RedirectIfAuthed>
        }
      />
      <Route
        path="/"
        element={
          <RequireAdmin>
            <AdminLayout
              locale={locale}
              onToggleLocale={toggleLocale}
              theme={theme}
              onToggleTheme={toggleTheme}
            />
          </RequireAdmin>
        }
      >
        <Route index element={<OverviewPage locale={locale} />} />
        <Route path="merchants" element={<MerchantsPage locale={locale} />} />
        <Route path="offers" element={<OffersCategoriesPage locale={locale} />} />
        <Route path="plans" element={<PlansSubscriptionsPage locale={locale} />} />
        <Route path="reports" element={<ReportsPage locale={locale} />} />
        <Route path="banners" element={<BannersPage locale={locale} />} />
        <Route
          path="settings"
          element={
            <SettingsPage
              locale={locale}
              onToggleLocale={toggleLocale}
              theme={theme}
              onToggleTheme={toggleTheme}
            />
          }
        />
      </Route>
      <Route path="*" element={<Navigate to="/" replace />} />
    </Routes>
  );
}

export function App() {
  return (
    <AuthProvider>
      <HashRouter>
        <AppRoutes />
      </HashRouter>
    </AuthProvider>
  );
}

export default App;
