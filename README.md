# Winha (وينها) — Mobile & Admin Web UI Preview

Winha (**وينها**) is a bilingual (Arabic RTL default / English LTR) local offers and discovery platform connecting customers with nearby stores, cafes, restaurants, and services, paired with merchant tools and an administrative web dashboard.

> **Current Phase Scope:** **Sign-in is the only end-to-end working feature.** All catalog, filtering, favorites, reporting, store submission, offer publishing, moderation, subscription, and banner workflows are navigable UI previews backed by fixed local sample data, with zero operational backend requests.

---

## Project Structure

```text
Winha Project/
├── Wainha App2.png                  # Visual reference for branding, colors, and splash composition
├── Winha_Antigravity_UI_Prompt_EN.md
├── README.md
└── apps/
    ├── mobile/                      # Flutter app (iOS / Android / Web preview) — Customer + Merchant + Guest
    │   ├── assets/
    │   │   ├── fonts/Cairo.ttf      # Bundled Cairo variable font (no runtime network font fetch)
    │   │   └── images/              # riyadh_skyline.jpg, offer_cafe.jpg, offer_dining.jpg
    │   └── lib/
    │       ├── core/
    │       │   ├── auth/            # Decoupled AuthRepository, AuthController, LocalDemoAuthRepository
    │       │   ├── l10n/            # Arabic (RTL default) & English (LTR) strings + preferences
    │       │   ├── router/          # Role-guarded GoRouter configuration
    │       │   └── theme/           # Design tokens, Cairo typography, Light & Dark ThemeData
    │       ├── data/                # Fixed local sample data (cities, categories, stores, offers, plans)
    │       ├── shared/widgets/      # Reusable WinhaLogo, offer cards, badges, preview modal
    │       └── features/
    │           ├── splash/          # Splash screen (olive + Riyadh skyline + tagline + Get Started)
    │           ├── auth/            # Sign-in screen + Guest continuation + Demo quick-fill
    │           ├── customer/        # Home, Categories & Search, Offer/Store Details, Favorites & Account
    │           └── merchant/        # Merchant Home, My Offers, Add Offer preview, Add Store & Plans, Metrics
    └── admin-web/                   # React + TypeScript + Vite — Desktop/Laptop Admin Dashboard
        ├── public/images/           # riyadh_skyline.jpg, offer_cafe.jpg, offer_dining.jpg
        └── src/
            ├── auth/                # Admin AuthProvider, AuthContext, session expiry & role checks
            ├── i18n/                # Arabic (RTL) & English (LTR) labels
            ├── theme/tokens.css     # Olive/Sand/Cream CSS tokens, Light & Dark themes, responsive grid
            ├── data/sampleData.ts   # Fixed local sample stores, offers, categories, plans, reports, banners
            ├── components/          # Direction-aware collapsible sidebar layout, status badges, preview modal
            └── pages/               # SignIn, Overview, Merchants, Offers/Categories, Plans/Subscriptions, Reports/Banners/Settings
```

---

## Visual Design Tokens

| Token | Hex | Usage |
|---|---|---|
| Primary Olive | `#3B3E1D` | Primary actions, splash background, admin sidebar |
| Sand Accent | `#CDBA93` | Accents, badges, active navigation highlights |
| Warm Cream Background | `#EFE3CE` | Light mode background, splash logo & typography |
| Light Card Surface | `#FAF5E9` | Light mode cards, inputs, panels |
| Deep Olive (Dark Mode) | `#222613` | Dark mode scaffold background |

- **Typeface:** `Cairo` bundled locally in both `apps/mobile/assets/fonts/Cairo.ttf` and `apps/admin-web` (`@fontsource/cairo`).
- **Localization & Direction:** Arabic (`ar`, RTL — admin sidebar on the **right**) is default; English (`en`, LTR — admin sidebar on the **left**) is available via the local preview switch.
- **Appearance:** Light and Dark mode switches are included in both apps.

---

## Authentication Mode & Demo Preview Credentials

- **Authentication Mode:** **Local Demo / Preview Mode (`وضع المعاينة` / `Preview Mode`)**. No real backend auth provider or secret keys are stored in the repository.
- Authentication logic is isolated in `apps/mobile/lib/core/auth/` and `apps/admin-web/src/auth/` so a real authentication provider can be swapped in without modifying UI screens.

| Role | Email | Password | Target Interface |
|---|---|---|---|
| **Customer** | `customer@winha.demo` | `Winha123!` | Mobile Customer shell (`apps/mobile`) |
| **Merchant** | `merchant@winha.demo` | `Winha123!` | Mobile Merchant hub (`apps/mobile`) |
| **Admin** | `admin@winha.demo` | `Winha123!` | Web Admin Dashboard (`apps/admin-web`) |
| **Guest** | *(Tap "Continue as Guest" / "المتابعة كزائر")* | — | Mobile Customer preview (Account prompts to sign in; Merchant routes blocked) |

> **Route Protection & Validation:**
> - Trying `admin@winha.demo` in `apps/mobile` displays an admin-web-only error.
> - Trying `customer@winha.demo` or `merchant@winha.demo` in `apps/admin-web` displays a role-permission error.
> - Unauthenticated users are redirected to `/sign-in` (mobile) or `/login` (admin-web).
> - Guests and customers cannot navigate to `/merchant` routes.
> - Both apps include a **"Test Session Expiry"** control in Account/Settings to verify session invalidation and redirect back to Sign-In.

---

## Attachments & Assets

- Visual reference: `Wainha App2.png` (workspace root).
- Prompt specification: `Winha_Antigravity_UI_Prompt_EN.md` (workspace root).
- Local preview images: `apps/mobile/assets/images/` and `apps/admin-web/public/images/` (`riyadh_skyline.jpg`, `offer_cafe.jpg`, `offer_dining.jpg`).
- Note: `Winha_App_Requirements_AR_v2.docx` was not present in the workspace folder; sample copy, plans (`SAR 150`, `SAR 250`, `SAR 500`), and screen scopes follow `Winha_Antigravity_UI_Prompt_EN.md` and `Wainha App2.png`.

---

## Environment Variables

No environment variables or API keys are required in this preview phase. When connecting a real authentication backend later, configure endpoints via `.env.local` (ignored by `.gitignore` for `apps/admin-web`) or `--dart-define` (for `apps/mobile`), keeping secrets out of client-side source files.

---

## Run, Analysis & Build Commands

### Mobile App (`apps/mobile` — Flutter)

```powershell
cd "apps/mobile"
flutter pub get
flutter analyze
flutter test
flutter build web --release
# Optional on configured devices:
# flutter run -d chrome
# flutter run            # Connected Android emulator/device
```

### Admin Web Dashboard (`apps/admin-web` — React + TypeScript + Vite)

```powershell
cd "apps/admin-web"
npm install
npm run dev              # Starts local dev server (http://localhost:5173)
npx tsc --noEmit         # TypeScript type-check
npm run lint             # oxlint check
npm run build            # Production Vite build (dist/)
npm run preview          # Preview production build
```

---

## Previewing Each Role

1. **Splash & Guest / Customer (`apps/mobile`)**:
   - Launch `apps/mobile`. On first launch, the Splash screen shows the olive + Riyadh skyline composition, **«كل اللي تبيه.. تلقاه وينها»**, and **ابدأ الآن / Get Started**.
   - Tap **Get Started** to open Sign-In. Tap **المتابعة كزائر / Continue as Guest** for Guest preview, or use `customer@winha.demo` / `Winha123!` to sign in as a Customer.
   - Explore Home (Riyadh city selector, search, 6 categories, banner carousel, featured offers, Nearby static section, full list), Categories & Search (filter sheet + empty-state preview), Offer & Store details (favorites, visit store preview, report reasons), and Favorites / Account / Settings (AR/EN, Light/Dark).
2. **Merchant (`apps/mobile`)**:
   - Sign in with `merchant@winha.demo` / `Winha123!`.
   - Explore Merchant Home (store approval & subscription status, remaining days, static metrics), Add Offer preview form (live preview, Featured Offer toggle, date/time pickers), My Offers (Draft / Scheduled / Active / Expired tabs), Add Store & Plans (`SAR 150`, `SAR 250`, `SAR 500` monthly vs annual), and Store / Subscription / Metrics.
3. **Admin (`apps/admin-web`)**:
   - Start `npm run dev` in `apps/admin-web` and open the local URL.
   - Sign in with `admin@winha.demo` / `Winha123!`.
   - Inspect Overview KPIs, Merchants & Stores (pending approval review, Approve/Reject/Suspend preview actions), Offers & Categories (bilingual categories), Plans & Subscriptions (`SAR 150 / 250 / 500` visual form + merchant subscriptions), Reports, Banners (local reorder preview), and Settings (AR RTL right sidebar / EN LTR left sidebar, Light/Dark, Session Expiry test, Sign Out) at `1024px`, `1280px`, and `1440px` widths.

---

## Verification Status

| Check | Result | Notes |
|---|---|---|
| `apps/mobile`: `flutter analyze` | Passed | 0 issues found |
| `apps/mobile`: `flutter test` | Passed (7/7) | Splash, invalid login, guest prompt, customer sign-in/AR-EN/sign-out, merchant hub & add-offer preview, admin mobile block, route guards & session expiry |
| `apps/mobile`: `flutter build web --release` | Passed | Output in `apps/mobile/build/web` |
| `apps/admin-web`: `npx tsc --noEmit` | Passed | 0 type errors |
| `apps/admin-web`: `npm run lint` (`oxlint`) | Passed | 0 warnings, 0 errors across 15 files |
| `apps/admin-web`: `npm run build` | Passed | Output in `apps/admin-web/dist` |
| Android APK / Emulator & iOS Simulator | Not tested | Android SDK licenses not accepted on host (`flutter doctor`); iOS builds require macOS/Xcode |
| Interactive Chrome DevTools browser session | Not tested | Chrome remote debugging permission prompt timed out (`chrome_devtools` `list_pages`) |
