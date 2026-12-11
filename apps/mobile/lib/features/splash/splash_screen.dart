import 'package:flutter/material.dart';
import '../../core/auth/auth_controller.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/theme/winha_tokens.dart';
import '../../shared/widgets/winha_logo.dart';

/// Splash screen matching the right-hand phone composition in Wainha App.png,
/// while using the updated Winha shopping-bag + location-pin logo.
class SplashScreen extends StatelessWidget {
  const SplashScreen({
    super.key,
    required this.authController,
    required this.preferences,
  });

  final AuthController authController;
  final AppPreferencesController preferences;

  @override
  Widget build(BuildContext context) {
    final s = WinhaStrings.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFF6B7448),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Clear Riyadh towers photo filling the viewport cleanly
          Image.asset(
            'assets/images/riyadh_skyline.jpg',
            fit: BoxFit.cover,
            alignment: Alignment.bottomCenter,
          ),

          // Diagonal soft olive-sage sky tint matching the right-hand phone in Wainha App.png,
          // keeping the lower Riyadh towers crisp, bright, and high-contrast.
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF5A633C).withValues(alpha: 0.72),
                  const Color(0xFF7A8A54).withValues(alpha: 0.42),
                  const Color(0xFFDCC9A1).withValues(alpha: 0.14),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.34, 0.62, 1.0],
              ),
            ),
          ),

          // Subtle translucent brand emblem watermark in the bottom-right corner
          // echoing the bottom-right pin watermark on the reference phone screen
          PositionedDirectional(
            bottom: 84,
            end: 20,
            child: IgnorePointer(
              child: WinhaLogo(
                size: 44,
                showWordmark: false,
                color: WinhaColors.warmCreamBg.withValues(alpha: 0.28),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: WinhaSpacing.xl,
                vertical: WinhaSpacing.md,
              ),
              child: Column(
                children: [
                  // Minimal top bar: language toggle only, keeping the upper sky clean
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        onPressed: preferences.toggleLocale,
                        icon: const Icon(
                          Icons.language,
                          size: 18,
                          color: WinhaColors.warmCreamBg,
                        ),
                        label: Text(
                          preferences.isArabic ? 'EN' : 'AR',
                          style: const TextStyle(
                            fontFamily: WinhaTheme.fontFamily,
                            fontWeight: FontWeight.w700,
                            color: WinhaColors.warmCreamBg,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const Spacer(flex: 2),

                  // Centered our WinhaLogo + wordmark + tagline directly underneath
                  WinhaLogo(
                    size: 92,
                    color: WinhaColors.warmCreamBg,
                    wordmarkText: s.brandName,
                  ),
                  const SizedBox(height: WinhaSpacing.xs),
                  Text(
                    s.tagline,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: WinhaTheme.fontFamily,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: WinhaColors.warmCreamBg,
                      shadows: [
                        Shadow(
                          color: WinhaColors.deepOliveDark.withValues(alpha: 0.45),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(flex: 5),

                  // Clean Get Started button near bottom without obscuring the towers
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      key: const Key('splash_get_started_btn'),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xCC5D6A3B),
                        foregroundColor: WinhaColors.warmCreamBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(WinhaRadii.pill),
                          side: BorderSide(
                            color: WinhaColors.sandAccent.withValues(alpha: 0.8),
                          ),
                        ),
                      ),
                      onPressed: authController.completeSplash,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            s.getStarted,
                            style: const TextStyle(
                              fontFamily: WinhaTheme.fontFamily,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: WinhaSpacing.xs),
                          const Icon(Icons.arrow_forward_rounded, size: 20),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: WinhaSpacing.xs),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
