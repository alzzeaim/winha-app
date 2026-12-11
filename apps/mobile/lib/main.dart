import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'core/auth/auth_controller.dart';
import 'core/auth/auth_repository.dart';
import 'core/l10n/app_strings.dart';
import 'core/router/app_router.dart';
import 'core/theme/winha_tokens.dart';

void main() {
  runApp(const WinhaApp());
}

class WinhaApp extends StatefulWidget {
  const WinhaApp({
    super.key,
    this.authRepository,
  });

  final AuthRepository? authRepository;

  @override
  State<WinhaApp> createState() => _WinhaAppState();
}

class _WinhaAppState extends State<WinhaApp> {
  late final AuthController _authController = AuthController(
    widget.authRepository ?? LocalDemoAuthRepository(),
  );
  final AppPreferencesController _preferences = AppPreferencesController();
  late final GoRouter _router = createWinhaRouter(
    authController: _authController,
    preferences: _preferences,
  );

  @override
  void dispose() {
    _router.dispose();
    _authController.dispose();
    _preferences.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _preferences,
      builder: (context, _) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'وينها | Winha',
          locale: _preferences.locale,
          supportedLocales: const [
            Locale('ar'),
            Locale('en'),
          ],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: WinhaTheme.light(),
          darkTheme: WinhaTheme.dark(),
          themeMode: _preferences.themeMode,
          routerConfig: _router,
        );
      },
    );
  }
}
