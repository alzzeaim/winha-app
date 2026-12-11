import 'package:go_router/go_router.dart';
import '../auth/auth_controller.dart';
import '../auth/auth_models.dart';
import '../l10n/app_strings.dart';
import '../../features/auth/merchant_onboarding_screen.dart';
import '../../features/auth/sign_in_screen.dart';
import '../../features/customer/customer_shell.dart';
import '../../features/customer/offer_store_details.dart';
import '../../features/merchant/add_offer_screen.dart';
import '../../features/merchant/merchant_shell.dart';
import '../../features/splash/splash_screen.dart';

GoRouter createWinhaRouter({
  required AuthController authController,
  required AppPreferencesController preferences,
}) {
  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: authController,
    redirect: (context, state) {
      final path = state.matchedLocation;

      // Always keep first launch on Splash until the user chooses Get Started
      if (!authController.hasCompletedSplash) {
        return path == '/splash' ? null : '/splash';
      }

      // Check active session validity (handles expiry cleanly)
      final hasSession = authController.validateActiveSession();
      final role = authController.currentRole;

      if (!hasSession || role == null) {
        if (path == '/sign-in' || path == '/onboarding/merchant') {
          return null;
        }
        return '/sign-in';
      }

      // Authenticated routes: protect customer & merchant paths strictly by role
      if (path == '/splash' ||
          path == '/sign-in' ||
          path == '/onboarding/merchant') {
        return role == UserRole.merchant ? '/merchant' : '/customer';
      }

      if (path.startsWith('/merchant') && role != UserRole.merchant) {
        return '/customer';
      }

      if (path.startsWith('/customer') &&
          role != UserRole.customer &&
          role != UserRole.guest) {
        return '/merchant';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (_, _) => SplashScreen(
          authController: authController,
          preferences: preferences,
        ),
      ),
      GoRoute(
        path: '/sign-in',
        builder: (_, _) => SignInScreen(
          authController: authController,
          preferences: preferences,
        ),
      ),
      GoRoute(
        path: '/onboarding/merchant',
        builder: (_, _) => const MerchantOnboardingScreen(),
      ),
      GoRoute(
        path: '/customer',
        builder: (_, _) => CustomerShell(
          authController: authController,
          preferences: preferences,
        ),
      ),
      GoRoute(
        path: '/customer/offer/:id',
        builder: (_, state) => OfferDetailScreen(
          offerId: state.pathParameters['id'] ?? 'of-1',
        ),
      ),
      GoRoute(
        path: '/customer/store/:id',
        builder: (_, state) => StoreDetailScreen(
          storeId: state.pathParameters['id'] ?? 'st-1',
        ),
      ),
      GoRoute(
        path: '/merchant',
        builder: (_, _) => MerchantShell(
          authController: authController,
          preferences: preferences,
        ),
      ),
      GoRoute(
        path: '/merchant/add-offer',
        builder: (_, _) => const AddOfferPreviewScreen(),
      ),
    ],
  );
}
