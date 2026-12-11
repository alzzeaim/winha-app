import React, { useEffect, useState } from 'react';
import type { Locale } from '../i18n/strings';
import { t } from '../i18n/strings';
import {
  AuthContext,
  type AdminRole,
  type AdminSession,
  type AuthErrorCode,
} from './authContext';

interface DemoUser {
  userId: string;
  email: string;
  passcode: string;
  nameAr: string;
  nameEn: string;
  role: AdminRole;
}

// Fictional demo accounts strictly for local preview mode.
const DEMO_USERS: DemoUser[] = [
  {
    userId: 'admin-001',
    email: 'admin@winha.demo',
    passcode: 'Winha123!',
    nameAr: 'مشرف وينها',
    nameEn: 'Winha Admin',
    role: 'admin',
  },
  {
    userId: 'cust-101',
    email: 'customer@winha.demo',
    passcode: 'Winha123!',
    nameAr: 'سارة العتيبي',
    nameEn: 'Sara Al-Otaibi',
    role: 'customer',
  },
  {
    userId: 'merch-201',
    email: 'merchant@winha.demo',
    passcode: 'Winha123!',
    nameAr: 'محمصة نجد المختصة',
    nameEn: 'Najd Specialty Roastery',
    role: 'merchant',
  },
];

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({
  children,
}) => {
  const [session, setSession] = useState<AdminSession | null>(null);
  const [isLoading, setIsLoading] = useState(false);
  const [errorCode, setErrorCode] = useState<AuthErrorCode>(null);

  useEffect(() => {
    if (!session) return;
    const msLeft = Math.max(0, session.expiresAt - Date.now());
    const timer = window.setTimeout(() => {
      setSession(null);
      setErrorCode('SESSION_EXPIRED');
    }, msLeft);
    return () => window.clearTimeout(timer);
  }, [session]);

  const signIn = async (email: string, password: string): Promise<boolean> => {
    setIsLoading(true);
    setErrorCode(null);

    await new Promise((resolve) => setTimeout(resolve, 260));

    const normalized = email.trim().toLowerCase();
    const user = DEMO_USERS.find(
      (u) => u.email === normalized && u.passcode === password,
    );

    if (!user) {
      setErrorCode('INVALID_CREDENTIALS');
      setIsLoading(false);
      return false;
    }

    if (user.role !== 'admin') {
      setErrorCode('ROLE_FORBIDDEN');
      setIsLoading(false);
      return false;
    }

    setSession({
      userId: user.userId,
      nameAr: user.nameAr,
      nameEn: user.nameEn,
      email: user.email,
      role: user.role,
      isDemoSession: true,
      expiresAt: Date.now() + 4 * 60 * 60 * 1000,
    });
    setIsLoading(false);
    return true;
  };

  const signOut = () => {
    setSession(null);
    setErrorCode(null);
  };

  const expireSessionForCheck = () => {
    setSession(null);
    setErrorCode('SESSION_EXPIRED');
  };

  const clearError = () => setErrorCode(null);

  const errorMessage = (locale: Locale): string | null => {
    switch (errorCode) {
      case 'INVALID_CREDENTIALS':
        return t(
          locale,
          'بيانات الدخول غير صحيحة. يرجى التحقق والمحاولة مجدداً.',
          'Invalid credentials. Please check your email and password.',
        );
      case 'ROLE_FORBIDDEN':
        return t(
          locale,
          'هذا الحساب لا يملك صلاحية المشرف للوصول إلى لوحة التحكم.',
          'This account does not have admin permission to access the dashboard.',
        );
      case 'SESSION_EXPIRED':
        return t(
          locale,
          'انتهت صلاحية الجلسة. يرجى تسجيل الدخول مجدداً.',
          'Your session has expired. Please sign in again.',
        );
      default:
        return null;
    }
  };

  return (
    <AuthContext.Provider
      value={{
        session,
        isAuthenticatedAdmin: session !== null && session.role === 'admin',
        isLoading,
        errorCode,
        isDemoMode: true,
        signIn,
        signOut,
        expireSessionForCheck,
        clearError,
        errorMessage,
      }}
    >
      {children}
    </AuthContext.Provider>
  );
};
