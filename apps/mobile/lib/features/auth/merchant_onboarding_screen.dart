import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/app_strings.dart';
import '../merchant/widgets/store_plans_view.dart';

/// Pre-login Merchant onboarding screen reached when a user on the Merchant
/// Sign-In tab does not have an account yet. Shows subscription plans and a
/// preview-only merchant join request form.
class MerchantOnboardingScreen extends StatelessWidget {
  const MerchantOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(s.t('انضم كتاجر في وينها', 'Join Winha as Merchant')),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(s.signInTitle),
          ),
        ],
      ),
      body: const SafeArea(
        child: StoreAndPlansPreviewContent(isOnboardingFlow: true),
      ),
    );
  }
}
