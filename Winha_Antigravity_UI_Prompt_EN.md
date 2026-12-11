# Antigravity Prompt for Winha Project Setup and UI Design

Work within the current Winha project workspace. First inspect the development environment and set up a runnable project structure. Then design and implement the mobile interfaces for customers and merchants, plus a separate web admin dashboard for desktop and laptop use. **Sign-in is the only feature that should work end to end.** Everything else in this phase is a navigable UI preview.

## Attachments and scope precedence

- **Wainha App2.webp** is the visual reference for the colors, branding, and splash screen shown on the left-hand phone. Use **Cairo** as the project typeface.
- **Winha_App_Requirements_AR_v2.docx** describes the product screens, roles, fields, and example data. It covers the full product. Follow this prompt for the current implementation scope and present the remaining product features as static previews.
- Use **وينها** in Arabic and **Winha** in English. Recreate the splash screen within the actual app viewport. Use separate logo and background assets when available. Follow the reference for color and composition, with the phone frame and surrounding objects kept outside the app interface.

## 1. Environment and project structure

1. Inspect the repository, its instructions, and available tooling. Check for an existing app, design system, or configured authentication. Write a short implementation plan and carry it out in the same session.
2. If the repository is empty, create **apps/mobile** with Flutter for a single iOS and Android app serving customers and merchants. Create **apps/admin-web** with React, TypeScript, and Vite for the admin dashboard. If the project already uses a suitable stack, keep its technology and structure.
3. Set up dependencies and run, analysis, and build commands for each app. Verify that the initial structure runs before building the screens. If an emulator or SDK is unavailable, complete the work that can proceed independently, run the available checks, and document what could not be tested.
4. Organize screens by role and feature. Separate routing, authentication, design components, translations, and preview data. Document colors, typography, spacing, and component states. Reuse components for buttons, fields, cards, and tables.
5. Update the README with the mobile and web commands, attachment and asset locations, environment variables, and instructions for previewing each role. Preserve existing repository changes.

## 2. Sign-in and implementation boundaries

- The mobile sign-in screen includes email and password fields and a **Continue as Guest** action (**المتابعة كزائر**). After sign-in, route customers and merchants to their respective interfaces. Provide a separate web sign-in page for admins.
- Keep authentication separate from the screens. Reuse the existing authentication provider if configured. Resolve the user's trusted role from the authenticated session and protect merchant and admin routes. Screen selection and direct navigation must respect the permissions already assigned to the session.
- If authentication is not configured, implement local demo sign-in with separate fictional accounts for the customer, merchant, and admin roles. Restrict demo access to development, show a clear **Preview Mode** label (**وضع المعاينة**), and document the demo credentials in the README. Keep demo mode explicitly selected and separate from real authentication errors. Keep secret keys out of source code and client-side files.
- Include field validation, a show or hide password control, loading and error states, and checks for sign-out, session expiry, and guest navigation.
- Allow navigation between screens and tabs, opening dialogs, previewing language and appearance changes, and entering values into form fields for display. Use fixed local sample data. Actions such as **Publish**, **Submit Report**, **Approve**, and **Visit Store** should open a clearly marked preview or be disabled. Display preview feedback only.
- Defer product databases, business APIs, saving, editing, deleting, uploading, payments, subscription activation, sending notifications or reports, live location and maps, and navigation to external stores. If sign-up or password recovery screens are shown, make them preview-only.

## 3. Visual design and branding

Use a polished, modern visual style informed by the reference, with olive and sand tones and comfortable spacing. Use this palette as the starting point:

| Use | Color |
|---|---|
| Primary olive, close to the reference swatch | **#3B3E1D** |
| Sand for accents, close to the reference swatch | **#CDBA93** |
| Warm cream background | **#EFE3CE** |
| Light card surface | **#FAF5E9** |
| Deep olive for dark mode | **#222613** |

- Use **Cairo** in both the mobile app and the admin dashboard. Default to Arabic with RTL layout and provide English with LTR layout. Include light and dark modes with a local preview switch. Check contrast and ensure prices, dates, and offer statuses remain easy to read.
- Use clear image cards, consistent icons, and bottom navigation on mobile. Use a sidebar, panels, and tables on the web. Maintain a clear heading hierarchy and consistent spacing. Prefer realistic product images or appropriate alternatives from the available assets.

### First mobile screen — Splash

Show the **splash screen before sign-in** on first launch. Use the left-hand phone in the reference as inspiration. Place a cream-colored logo and location pin over an olive background. When a suitable standalone asset is available, place the Riyadh skyline in the lower part of the screen and use an overlay to keep the logo and text legible.

Keep the Arabic tagline **«كل اللي تبيه.. تلقاه وينها»** and place a prominent **Get Started** button (**ابدأ الآن**) near the bottom. If a standalone background image is unavailable, use a simple olive background that preserves the composition.

Selecting **Get Started** opens the sign-in screen, where the user can continue as a guest and reach the home screen. Let the button determine when to continue. The admin dashboard starts at its own sign-in page.

## 4. Customer mobile interfaces

- **Home.** Show a city selector with Riyadh as the sample city, a search bar, category shortcuts, a Winha banner carousel, featured offers above the full offer list, and a **Nearby** section with static data. An offer card shows the product image, title, store, discount or price, and offer period when available.
- **Categories and search.** Include a category grid, sample results, a visual filter panel for category, city, store, discount, and proximity, and a preview of the empty state.
- **Offer and store details.** Show the image, title, description, offer period, price when available, featured badge, and store name. Include favorites, visit-store, and report-reason controls for preview. On the store page, show its branding, location, and sample offers.
- **Favorites, account, and settings.** Include examples of active and expired saved offers, the customer account, notifications, language and appearance settings, support, and **About Winha**. Prompt guests to sign in when they open the account area.

## 5. Merchant mobile interfaces

- **Add a store and view plans.** Show a visual form for the store name, logo, location, link, and contact information. Compare monthly and annual plans. Use the document's sample prices of **SAR 150, SAR 250, and SAR 500** and show the plan limits for active and featured offers.
- **Merchant home.** Show a store summary, approval and subscription status, time remaining, and sample metrics. Include a button that opens the add-offer screen.
- **My Offers and Add Offer.** Show draft, scheduled, active, and expired offers. The offer preview form includes a title, optional description, image, start and end dates and times, category, a **Featured Offer** toggle (**عرض مميز**), and a link when available. Allow users to preview the fields locally.
- **Store, subscription, and metrics.** Show store information, the remaining offer allowance, the plan summary, and static views and clicks.

## 6. Winha admin dashboard for desktop and laptop

Build a separate web dashboard with layouts for **1,024 px, 1,280 px, and 1,440 px** widths. Place the sidebar on the right in Arabic and on the left in English, and make it collapsible when space is limited. Keep tables readable and allow scrolling within a table when needed.

- **Sign-in and overview.** Provide a separate admin sign-in page and show sample metrics for stores, offers, subscriptions, and reports, plus sample activity.
- **Merchants and stores.** Show a list, a sample approval request, and store details. Include status indicators and preview controls for approval, rejection, and suspension.
- **Offers and categories.** Provide preview tables and detail screens, offer statuses, and category names in Arabic and English.
- **Plans and subscriptions.** Show a list, a detail view, and a visual form for price, duration, limits, and benefits. Include a merchant subscriptions screen with status indicators.
- **Reports, banners, and settings.** Show sample reports with reasons and details, a screen for listing, ordering, and previewing Winha banners, and settings for the dashboard language, appearance, and admin account.

## 7. Verification and handoff

1. Run the available analysis and build checks for each app. Review Arabic and English, RTL and LTR, light and dark modes, and mobile and laptop layouts.
2. Test the splash screen, sign-in, guest continuation, role-based routing, invalid credentials, and merchant and admin route protection. Confirm that navigation reaches all listed screens.
3. Verify that form and button interactions leave preview data unchanged and that business screens send no operational requests. If real authentication is configured, network requests for this phase are limited to authentication and session handling.
4. Deliver the code in the workspace with run commands, instructions for previewing each role, check results, and the current authentication mode. Identify any platform that could not be tested. Stop when this phase is complete.
