import React, { useState } from 'react';
import { NavLink, Outlet } from 'react-router-dom';
import {
  CreditCard,
  Flag,
  Image as ImageIcon,
  Languages,
  LayoutDashboard,
  LogOut,
  Moon,
  PanelLeftClose,
  PanelLeftOpen,
  Settings,
  Store,
  Sun,
  Tag,
} from 'lucide-react';
import { useAuth } from '../auth/authContext';
import { ADMIN_STRINGS, t, type Locale, type ThemeMode } from '../i18n/strings';
import { PreviewBanner, StatusBadge, WinhaPinMark } from './UiPrimitives';

interface AdminLayoutProps {
  locale: Locale;
  onToggleLocale: () => void;
  theme: ThemeMode;
  onToggleTheme: () => void;
}

export const AdminLayout: React.FC<AdminLayoutProps> = ({
  locale,
  onToggleLocale,
  theme,
  onToggleTheme,
}) => {
  const { session, signOut, isDemoMode } = useAuth();
  const [collapsed, setCollapsed] = useState(false);

  const navItems = [
    {
      to: '/',
      end: true,
      icon: LayoutDashboard,
      label: t(locale, 'نظرة عامة', 'Overview'),
    },
    {
      to: '/merchants',
      icon: Store,
      label: t(locale, 'التجار والمتاجر', 'Merchants & Stores'),
    },
    {
      to: '/offers',
      icon: Tag,
      label: t(locale, 'العروض والتصنيفات', 'Offers & Categories'),
    },
    {
      to: '/plans',
      icon: CreditCard,
      label: t(locale, 'الباقات والاشتراكات', 'Plans & Subscriptions'),
    },
    {
      to: '/reports',
      icon: Flag,
      label: t(locale, 'البلاغات', 'Reports'),
    },
    {
      to: '/banners',
      icon: ImageIcon,
      label: t(locale, 'بنرات وينها', 'Winha Banners'),
    },
    {
      to: '/settings',
      icon: Settings,
      label: t(locale, 'الإعدادات', 'Settings'),
    },
  ];

  return (
    <div className="app-shell">
      <aside className={`sidebar ${collapsed ? 'collapsed' : ''}`}>
        <div className="sidebar-brand">
          <div className="brand-mark">
            <WinhaPinMark size={28} color="#EFE3CE" />
            {!collapsed && (
              <span>{t(locale, ADMIN_STRINGS.brandName.ar, ADMIN_STRINGS.brandName.en)}</span>
            )}
          </div>
          <button
            type="button"
            className="btn-icon"
            style={{ borderColor: 'rgba(205, 186, 147, 0.3)', color: '#EFE3CE' }}
            onClick={() => setCollapsed((c) => !c)}
            title={t(locale, 'طي/توسيع القائمة', 'Collapse sidebar')}
          >
            {collapsed ? <PanelLeftOpen size={16} /> : <PanelLeftClose size={16} />}
          </button>
        </div>

        <nav className="nav-list" aria-label="Admin navigation">
          {navItems.map((item) => {
            const Icon = item.icon;
            return (
              <NavLink
                key={item.to}
                to={item.to}
                end={item.end}
                className={({ isActive }) =>
                  `nav-item ${isActive ? 'active' : ''}`
                }
                title={item.label}
              >
                <Icon size={18} />
                {!collapsed && <span>{item.label}</span>}
              </NavLink>
            );
          })}
        </nav>

        <div style={{ borderTop: '1px solid rgba(205,186,147,0.2)', paddingTop: 12 }}>
          <button
            type="button"
            className="nav-item"
            style={{ width: '100%', background: 'transparent', border: 'none', cursor: 'pointer' }}
            onClick={signOut}
            data-testid="admin-sidebar-signout"
          >
            <LogOut size={18} />
            {!collapsed && (
              <span>{t(locale, ADMIN_STRINGS.signOut.ar, ADMIN_STRINGS.signOut.en)}</span>
            )}
          </button>
        </div>
      </aside>

      <div className="main-area">
        <header className="topbar">
          <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
            <strong style={{ fontSize: 17 }}>
              {t(locale, ADMIN_STRINGS.dashboardTitle.ar, ADMIN_STRINGS.dashboardTitle.en)}
            </strong>
            {isDemoMode && (
              <StatusBadge
                label={t(locale, ADMIN_STRINGS.previewMode.ar, ADMIN_STRINGS.previewMode.en)}
                tone="warning"
              />
            )}
          </div>

          <div style={{ display: 'flex', alignItems: 'center', gap: 8, flexWrap: 'wrap' }}>
            <button
              type="button"
              className="btn-icon"
              onClick={onToggleLocale}
              data-testid="toggle-locale-btn"
            >
              <Languages size={16} />
              <span>{locale === 'ar' ? 'English (LTR)' : 'العربية (RTL)'}</span>
            </button>

            <button
              type="button"
              className="btn-icon"
              onClick={onToggleTheme}
              data-testid="toggle-theme-btn"
            >
              {theme === 'dark' ? <Sun size={16} /> : <Moon size={16} />}
              <span>
                {theme === 'dark'
                  ? t(locale, 'الوضع الفاتح', 'Light')
                  : t(locale, 'الوضع الداكن', 'Dark')}
              </span>
            </button>

            <span style={{ fontSize: 13, color: 'var(--text-secondary)', fontWeight: 600 }}>
              {session ? t(locale, session.nameAr, session.nameEn) : ''}
            </span>
          </div>
        </header>

        <main className="content-container">
          <PreviewBanner locale={locale} />
          <Outlet />
        </main>
      </div>
    </div>
  );
};
