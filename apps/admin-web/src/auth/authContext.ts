import { createContext, useContext } from 'react';
import type { Locale } from '../i18n/strings';

export type AdminRole = 'admin' | 'customer' | 'merchant';

export interface AdminSession {
  userId: string;
  nameAr: string;
  nameEn: string;
  email: string;
  role: AdminRole;
  isDemoSession: boolean;
  expiresAt: number;
}

export type AuthErrorCode =
  | 'INVALID_CREDENTIALS'
  | 'ROLE_FORBIDDEN'
  | 'SESSION_EXPIRED'
  | null;

export interface AuthContextValue {
  session: AdminSession | null;
  isAuthenticatedAdmin: boolean;
  isLoading: boolean;
  errorCode: AuthErrorCode;
  isDemoMode: boolean;
  signIn: (email: string, password: string) => Promise<boolean>;
  signOut: () => void;
  expireSessionForCheck: () => void;
  clearError: () => void;
  errorMessage: (locale: Locale) => string | null;
}

export const AuthContext = createContext<AuthContextValue | null>(null);

export function useAuth(): AuthContextValue {
  const ctx = useContext(AuthContext);
  if (!ctx) throw new Error('useAuth must be used within AuthProvider');
  return ctx;
}
