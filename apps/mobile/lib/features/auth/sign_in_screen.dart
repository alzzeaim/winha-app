import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/auth/auth_controller.dart';
import '../../core/auth/auth_models.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/theme/winha_tokens.dart';
import '../../shared/widgets/winha_components.dart';
import '../../shared/widgets/winha_logo.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({
    super.key,
    required this.authController,
    required this.preferences,
  });

  final AuthController authController;
  final AppPreferencesController preferences;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  late final TabController _roleTabController = TabController(
    length: 2,
    vsync: this,
  );
  bool _obscurePassword = true;

  bool get _isMerchantTab => _roleTabController.index == 1;

  @override
  void initState() {
    super.initState();
    _roleTabController.addListener(() {
      if (!_roleTabController.indexIsChanging) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _roleTabController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    widget.authController.clearError();
    if (!_formKey.currentState!.validate()) return;
    await widget.authController.signIn(
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  void _fillDemo(String email, String password, {required int tabIndex}) {
    widget.authController.clearError();
    _roleTabController.animateTo(tabIndex);
    setState(() {
      _emailController.text = email;
      _passwordController.text = password;
    });
  }

  String? _errorText(WinhaStrings s, AuthFailureReason? reason) {
    return switch (reason) {
      AuthFailureReason.invalidCredentials => s.invalidCredentials,
      AuthFailureReason.adminRestrictedToWeb => s.adminUseWebOnly,
      AuthFailureReason.sessionExpired => s.sessionExpiredError,
      null => null,
    };
  }

  void _openPreviewAuthSheet(BuildContext context, {required bool isSignUp}) {
    final s = WinhaStrings.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          WinhaSpacing.lg,
          0,
          WinhaSpacing.lg,
          WinhaSpacing.xl + MediaQuery.of(ctx).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              isSignUp ? s.createAccount : s.forgotPassword,
              style: Theme.of(ctx).textTheme.titleLarge,
            ),
            const SizedBox(height: WinhaSpacing.xs),
            const PreviewModeBanner(compact: true),
            const SizedBox(height: WinhaSpacing.md),
            TextField(
              decoration: InputDecoration(
                labelText: s.emailLabel,
                prefixIcon: const Icon(Icons.email_outlined),
              ),
            ),
            if (isSignUp) ...[
              const SizedBox(height: WinhaSpacing.sm),
              TextField(
                decoration: InputDecoration(
                  labelText: s.t('الاسم الكامل', 'Full Name'),
                  prefixIcon: const Icon(Icons.person_outline),
                ),
              ),
            ],
            const SizedBox(height: WinhaSpacing.md),
            FilledButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                showWinhaPreviewDialog(
                  context,
                  actionLabel: isSignUp ? s.createAccount : s.forgotPassword,
                );
              },
              child: Text(
                isSignUp
                    ? s.t('معاينة التسجيل', 'Preview Sign Up')
                    : s.t('معاينة استعادة كلمة المرور', 'Preview Reset Link'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: widget.authController,
      builder: (context, _) {
        final errorText = _errorText(s, widget.authController.failureReason);
        final loading = widget.authController.isLoading;

        return Scaffold(
          appBar: AppBar(
            title: Text(s.brandName),
            actions: [
              IconButton(
                tooltip: s.t('تبديل المظهر', 'Toggle theme'),
                onPressed: widget.preferences.toggleThemeMode,
                icon: Icon(
                  widget.preferences.isDark
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                ),
              ),
              TextButton(
                onPressed: widget.preferences.toggleLocale,
                child: Text(widget.preferences.isArabic ? 'EN' : 'AR'),
              ),
            ],
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(WinhaSpacing.lg),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: WinhaLogo(
                          size: 64,
                          color: theme.colorScheme.primary,
                          wordmarkText: s.brandName,
                        ),
                      ),
                      const SizedBox(height: WinhaSpacing.md),
                      if (widget.authController.isDemoMode)
                        const PreviewModeBanner(),
                      const SizedBox(height: WinhaSpacing.md),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(WinhaSpacing.lg),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  s.signInTitle,
                                  style: theme.textTheme.headlineMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _isMerchantTab
                                      ? s.t(
                                          'سجّل الدخول بحساب التاجر لإدارة متجرك وعروضك',
                                          'Sign in with a merchant account to manage your store and offers',
                                        )
                                      : s.t(
                                          'سجّل الدخول بحساب العميل لتصفح العروض والمفضلة',
                                          'Sign in with a customer account to browse offers and favorites',
                                        ),
                                  style: theme.textTheme.bodyMedium,
                                ),
                                const SizedBox(height: WinhaSpacing.md),

                                // Two tabs above sign-in credentials: 1) Customer, 2) Merchant
                                Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surfaceContainerHighest,
                                    borderRadius: BorderRadius.circular(
                                      WinhaRadii.pill,
                                    ),
                                    border: Border.all(
                                      color: theme.colorScheme.outline,
                                    ),
                                  ),
                                  child: TabBar(
                                    controller: _roleTabController,
                                    onTap: (_) {
                                      widget.authController.clearError();
                                      setState(() {});
                                    },
                                    labelPadding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    dividerColor: Colors.transparent,
                                    indicatorSize: TabBarIndicatorSize.tab,
                                    indicator: BoxDecoration(
                                      color: theme.colorScheme.primary,
                                      borderRadius: BorderRadius.circular(
                                        WinhaRadii.pill,
                                      ),
                                    ),
                                    labelColor: theme.colorScheme.onPrimary,
                                    unselectedLabelColor:
                                        theme.textTheme.bodyLarge?.color,
                                    labelStyle: const TextStyle(
                                      fontFamily: WinhaTheme.fontFamily,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                    tabs: [
                                      Tab(
                                        key: const Key('sign_in_tab_customer'),
                                        height: 42,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const Icon(
                                              Icons.shopping_bag_outlined,
                                              size: 18,
                                            ),
                                            const SizedBox(width: 6),
                                            Flexible(
                                              child: Text(
                                                s.t('عميل', 'Customer'),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Tab(
                                        key: const Key('sign_in_tab_merchant'),
                                        height: 42,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const Icon(
                                              Icons.storefront_outlined,
                                              size: 18,
                                            ),
                                            const SizedBox(width: 6),
                                            Flexible(
                                              child: Text(
                                                s.t('تاجر', 'Merchant'),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: WinhaSpacing.md),

                                if (errorText != null) ...[
                                  Container(
                                    key: const Key('sign_in_error_banner'),
                                    padding: const EdgeInsets.all(
                                      WinhaSpacing.sm,
                                    ),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.error.withValues(
                                        alpha: 0.12,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        WinhaRadii.md,
                                      ),
                                      border: Border.all(
                                        color: theme.colorScheme.error
                                            .withValues(alpha: 0.45),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.error_outline,
                                          color: theme.colorScheme.error,
                                          size: 20,
                                        ),
                                        const SizedBox(width: WinhaSpacing.xs),
                                        Expanded(
                                          child: Text(
                                            errorText,
                                            style: theme.textTheme.bodyMedium
                                                ?.copyWith(
                                              color: theme.colorScheme.error,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: WinhaSpacing.md),
                                ],

                                TextFormField(
                                  key: const Key('sign_in_email_field'),
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  textDirection: TextDirection.ltr,
                                  decoration: InputDecoration(
                                    labelText: s.emailLabel,
                                    hintText: _isMerchantTab
                                        ? 'merchant@winha.demo'
                                        : 'customer@winha.demo',
                                    prefixIcon: const Icon(Icons.email_outlined),
                                  ),
                                  validator: (value) {
                                    final v = (value ?? '').trim();
                                    if (v.isEmpty) return s.emailRequired;
                                    if (!v.contains('@') || !v.contains('.')) {
                                      return s.emailInvalid;
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: WinhaSpacing.sm),

                                TextFormField(
                                  key: const Key('sign_in_password_field'),
                                  controller: _passwordController,
                                  obscureText: _obscurePassword,
                                  textDirection: TextDirection.ltr,
                                  decoration: InputDecoration(
                                    labelText: s.passwordLabel,
                                    prefixIcon: const Icon(Icons.lock_outline),
                                    suffixIcon: IconButton(
                                      key: const Key('toggle_password_btn'),
                                      onPressed: () => setState(() {
                                        _obscurePassword = !_obscurePassword;
                                      }),
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                      ),
                                    ),
                                  ),
                                  validator: (value) {
                                    final v = value ?? '';
                                    if (v.isEmpty) return s.passwordRequired;
                                    if (v.length < 6) return s.passwordTooShort;
                                    return null;
                                  },
                                ),
                                const SizedBox(height: WinhaSpacing.xs),

                                Align(
                                  alignment: AlignmentDirectional.centerEnd,
                                  child: TextButton(
                                    onPressed: () => _openPreviewAuthSheet(
                                      context,
                                      isSignUp: false,
                                    ),
                                    child: Text(s.forgotPassword),
                                  ),
                                ),
                                const SizedBox(height: WinhaSpacing.xs),

                                SizedBox(
                                  height: 50,
                                  child: FilledButton(
                                    key: const Key('sign_in_submit_btn'),
                                    onPressed: loading ? null : _submit,
                                    child: loading
                                        ? const SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2.4,
                                            ),
                                          )
                                        : Text(s.signInButton),
                                  ),
                                ),
                                const SizedBox(height: WinhaSpacing.sm),

                                if (!_isMerchantTab) ...[
                                  SizedBox(
                                    height: 48,
                                    child: OutlinedButton.icon(
                                      key: const Key('continue_as_guest_btn'),
                                      onPressed: loading
                                          ? null
                                          : widget.authController.continueAsGuest,
                                      icon: const Icon(Icons.person_outline),
                                      label: Text(s.continueAsGuest),
                                    ),
                                  ),
                                  const SizedBox(height: WinhaSpacing.xs),
                                  Center(
                                    child: TextButton(
                                      onPressed: () => _openPreviewAuthSheet(
                                        context,
                                        isSignUp: true,
                                      ),
                                      child: Text(s.createAccount),
                                    ),
                                  ),
                                ] else ...[
                                  SizedBox(
                                    height: 48,
                                    child: OutlinedButton.icon(
                                      key: const Key('merchant_onboarding_btn'),
                                      onPressed: loading
                                          ? null
                                          : () => context.push(
                                                '/onboarding/merchant',
                                              ),
                                      icon: const Icon(
                                        Icons.workspace_premium_outlined,
                                      ),
                                      label: Text(
                                        s.t(
                                          'ليس لديك حساب؟ الباقات وطلب الانضمام',
                                          'No account? View Plans & Join Request',
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),

                      if (widget.authController.isDemoMode) ...[
                        const SizedBox(height: WinhaSpacing.md),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(WinhaSpacing.md),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  s.demoQuickFillTitle,
                                  style: theme.textTheme.titleMedium,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  s.t(
                                    'استخدم أحد الحسابات التجريبية لمعاينة واجهة العميل أو التاجر:',
                                    'Use a demo account to preview Customer or Merchant roles:',
                                  ),
                                  style: theme.textTheme.bodyMedium,
                                ),
                                const SizedBox(height: WinhaSpacing.sm),
                                Wrap(
                                  spacing: WinhaSpacing.xs,
                                  runSpacing: WinhaSpacing.xs,
                                  children: [
                                    ActionChip(
                                      key: const Key('fill_customer_demo_btn'),
                                      avatar: const Icon(
                                        Icons.shopping_bag_outlined,
                                        size: 16,
                                      ),
                                      label: Text(s.useCustomerDemo),
                                      onPressed: () => _fillDemo(
                                        'customer@winha.demo',
                                        'Winha123!',
                                        tabIndex: 0,
                                      ),
                                    ),
                                    ActionChip(
                                      key: const Key('fill_merchant_demo_btn'),
                                      avatar: const Icon(
                                        Icons.storefront_outlined,
                                        size: 16,
                                      ),
                                      label: Text(s.useMerchantDemo),
                                      onPressed: () => _fillDemo(
                                        'merchant@winha.demo',
                                        'Winha123!',
                                        tabIndex: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
