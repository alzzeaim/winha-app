import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winha_mobile/core/auth/auth_controller.dart';
import 'package:winha_mobile/core/auth/auth_models.dart';
import 'package:winha_mobile/core/auth/auth_repository.dart';
import 'package:winha_mobile/core/l10n/app_strings.dart';
import 'package:winha_mobile/core/router/app_router.dart';
import 'package:winha_mobile/main.dart';

void main() {
  Widget buildTestApp() {
    return WinhaApp(
      authRepository: LocalDemoAuthRepository(simulatedDelay: Duration.zero),
    );
  }

  void usePhoneViewport(WidgetTester tester) {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Future<void> tapWithEnsureVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('Splash requires Get Started tap before opening Sign-In', (
    tester,
  ) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    expect(find.textContaining('وينها — العروض أقرب مما تتوقع'), findsOneWidget);
    expect(find.byKey(const Key('splash_get_started_btn')), findsOneWidget);

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('splash_get_started_btn')),
    );

    expect(find.byKey(const Key('sign_in_submit_btn')), findsOneWidget);
    expect(find.byKey(const Key('continue_as_guest_btn')), findsOneWidget);
    expect(find.byKey(const Key('sign_in_tab_customer')), findsOneWidget);
    expect(find.byKey(const Key('sign_in_tab_merchant')), findsOneWidget);

    // Tapping Merchant tab switches active tab above credentials,
    // hides Continue as Guest, and shows Plans & Join Request CTA
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('sign_in_tab_merchant')),
    );
    expect(find.textContaining('merchant@winha.demo'), findsOneWidget);
    expect(find.byKey(const Key('continue_as_guest_btn')), findsNothing);
    expect(find.byKey(const Key('merchant_onboarding_btn')), findsOneWidget);

    // Role resolution comes from authenticated session, not selected tab
    await tester.enterText(
      find.byKey(const Key('sign_in_email_field')),
      'customer@winha.demo',
    );
    await tester.enterText(
      find.byKey(const Key('sign_in_password_field')),
      'Winha123!',
    );
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('sign_in_submit_btn')),
    );
    expect(find.text('العروض المميزة'), findsOneWidget);
  });

  testWidgets('Merchant tab opens Plans and Join Request page when no account', (
    tester,
  ) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('splash_get_started_btn')),
    );

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('sign_in_tab_merchant')),
    );
    expect(find.byKey(const Key('continue_as_guest_btn')), findsNothing);

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('merchant_onboarding_btn')),
    );

    expect(find.text('باقات التجار وطلب الانضمام'), findsOneWidget);
    expect(find.textContaining('SAR 50 •'), findsOneWidget);
    expect(find.textContaining('SAR 150 •'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('SAR 250 •'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('SAR 250 •'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('SAR 500 •'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('SAR 500 •'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.byKey(const Key('submit_merchant_request_preview_btn')),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('submit_merchant_request_preview_btn')),
    );
    expect(find.textContaining('معاينة فقط'), findsOneWidget);
  });

  testWidgets('Invalid credentials show inline error and block sign-in', (
    tester,
  ) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('splash_get_started_btn')),
    );

    await tester.enterText(
      find.byKey(const Key('sign_in_email_field')),
      'wrong@winha.demo',
    );
    await tester.enterText(
      find.byKey(const Key('sign_in_password_field')),
      'WrongPass1',
    );
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('sign_in_submit_btn')),
    );

    expect(find.byKey(const Key('sign_in_error_banner')), findsOneWidget);
    expect(find.byKey(const Key('sign_in_submit_btn')), findsOneWidget);
  });

  testWidgets('Guest continuation opens Customer Home and prompts in Account', (
    tester,
  ) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('splash_get_started_btn')),
    );

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('continue_as_guest_btn')),
    );

    // Customer home defaults to All Cities, shows 80% search + filter box, notifications, 7 PDF categories, and floating bottom nav
    expect(find.text('جميع المدن'), findsOneWidget);
    expect(find.byKey(const Key('home_search_field')), findsOneWidget);
    expect(find.byKey(const Key('home_filter_box_btn')), findsOneWidget);
    expect(find.byKey(const Key('home_notifications_btn')), findsOneWidget);
    expect(find.byKey(const Key('floating_bottom_nav_bar')), findsOneWidget);
    expect(find.text('الملابس'), findsOneWidget);
    expect(find.text('البخور والدخون'), findsOneWidget);

    // Home filter box opens filter options (featured, regular, up to 30%, etc.)
    await tester.tap(find.byKey(const Key('home_filter_box_btn')));
    await tester.pumpAndSettle();
    expect(find.text('عروض حتى 30%'), findsOneWidget);
    await tester.tap(find.text('تطبيق'));
    await tester.pumpAndSettle();

    // Featured offer card shows discount, title, store, current & crossed-out price, and date/time expiry
    expect(find.text('خصم 30%'), findsWidgets);
    expect(find.text('42 ر.س'), findsWidgets);
    expect(find.textContaining('11:59 م'), findsWidgets);

    // Toggle 2-column grid / list perspective on Home
    await tester.scrollUntilVisible(
      find.byKey(const Key('home_view_mode_toggle')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('home_view_mode_toggle')),
    );
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('home_view_mode_toggle')),
    );

    // Location opt-out toggle in Nearby section works for UI preview
    await tester.scrollUntilVisible(
      find.byKey(const Key('nearby_location_toggle_btn')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('nearby_location_toggle_btn')),
    );
    expect(find.byKey(const Key('nearby_location_disabled_card')), findsOneWidget);
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('nearby_location_toggle_btn')),
    );

    // Open Account tab -> guest prompt appears
    await tester.tap(find.text('حسابي'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('guest_account_prompt_card')), findsOneWidget);
  });

  testWidgets('Customer sign-in, language toggle, and sign-out work end-to-end', (
    tester,
  ) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('splash_get_started_btn')),
    );

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('fill_customer_demo_btn')),
    );
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('sign_in_submit_btn')),
    );

    // Customer Home loaded
    expect(find.text('العروض المميزة'), findsOneWidget);

    // Navigate to Account & switch to English LTR
    await tester.tap(find.text('حسابي'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('اللغة الإنجليزية (LTR)'));
    await tester.pumpAndSettle();

    expect(find.text('Account & Settings'), findsOneWidget);

    // Sign out returns to Sign-In
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('customer_sign_out_btn')),
    );
    expect(find.byKey(const Key('sign_in_submit_btn')), findsOneWidget);
  });

  testWidgets('Merchant sign-in routes to Merchant Hub and Add Offer preview', (
    tester,
  ) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('splash_get_started_btn')),
    );

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('fill_merchant_demo_btn')),
    );
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('sign_in_submit_btn')),
    );

    expect(find.text('لوحة التاجر'), findsOneWidget);

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('merchant_home_add_offer_btn')),
    );

    expect(find.text('إضافة عرض جديد'), findsOneWidget);
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('publish_offer_preview_btn')),
    );

    expect(find.textContaining('معاينة فقط'), findsOneWidget);
  });

  testWidgets('Admin account is blocked on mobile with clear error message', (
    tester,
  ) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('splash_get_started_btn')),
    );

    await tester.enterText(
      find.byKey(const Key('sign_in_email_field')),
      'admin@winha.demo',
    );
    await tester.enterText(
      find.byKey(const Key('sign_in_password_field')),
      'Winha123!',
    );
    await tapWithEnsureVisible(
      tester,
      find.byKey(const Key('sign_in_submit_btn')),
    );

    expect(find.byKey(const Key('sign_in_error_banner')), findsOneWidget);
    expect(find.byKey(const Key('sign_in_submit_btn')), findsOneWidget);
  });

  testWidgets('Route guard protects merchant routes from guests and customers', (
    tester,
  ) async {
    usePhoneViewport(tester);
    final controller = AuthController(
      LocalDemoAuthRepository(simulatedDelay: Duration.zero),
    );
    final prefs = AppPreferencesController();
    final router = createWinhaRouter(
      authController: controller,
      preferences: prefs,
    );

    await tester.pumpWidget(
      MaterialApp.router(routerConfig: router),
    );
    await tester.pumpAndSettle();

    controller.continueAsGuest();
    await tester.pumpAndSettle();
    router.go('/merchant');
    await tester.pumpAndSettle();
    expect(router.routerDelegate.currentConfiguration.uri.path, '/customer');

    await controller.signIn(
      email: 'customer@winha.demo',
      password: 'Winha123!',
    );
    await tester.pumpAndSettle();
    router.go('/merchant');
    await tester.pumpAndSettle();
    expect(router.routerDelegate.currentConfiguration.uri.path, '/customer');

    // Session expiry invalidates session cleanly and redirects to sign-in
    controller.expireSessionForCheck();
    await tester.pumpAndSettle();
    expect(controller.isAuthenticated, isFalse);
    expect(controller.failureReason, AuthFailureReason.sessionExpired);
    expect(router.routerDelegate.currentConfiguration.uri.path, '/sign-in');

    router.dispose();
    controller.dispose();
    prefs.dispose();
  });
}
