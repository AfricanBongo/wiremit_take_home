<p align="center">
  <img src="assets/app_icon/wiremit-logo.png" alt="Wiremit" width="80" />
</p>

<h1 align="center">Wiremit Take-Home Practical</h1>
<p align="center">Donell Mtabvuri · Mobile Developer (Flutter)</p>

<p align="center">
  <a href="https://www.figma.com/design/vGMkGET00MphA4AkUdKfPb/Wiremit-Take-Home?node-id=2-76&t=rn43Fz9HXUw1ek7j-1">Figma Design File</a> · <a href="DECISIONS.md">Decisions</a> · <a href="AI_USAGE.md">AI Usage</a>
</p>

<p align="center">
  <img src="https://github.com/AfricanBongo/wiremit_take_home/actions/workflows/ci.yml/badge.svg" alt="CI" />
</p>

---

## Showcase

| Dashboard | Dashboard - Dark | Card Details | Selfie Check |
|:---------:|:----------:|:----------:|:---------------:|
| <img src="docs/screenshots/dashboard.png" alt="Dashboard" height="400"> | <img src="docs/screenshots/dashboard-dark.png" alt="Dashboard - Dark Mode" height="400"> | <img src="docs/screenshots/card-details.png" alt="Card Details" height="400"> | <img src="docs/screenshots/selfie-check.png" alt="Selfie Check" height="400"> |

---

## Table of Contents

- [Getting Started](#getting-started)
- [Testing Devices & Debug Switches](#testing-devices--debug-switches)
- [Architecture & Patterns](#architecture--patterns)
- [Privacy](#privacy)
- [Performance](#performance)
- [Dependencies](#dependencies)
- [UX Rationale](#ux-rationale)
- [Add to Wallet](#add-to-wallet)
- [Assumptions](#assumptions)
- [What I Would Do Next](#what-i-would-do-next)
- [What I Did Not Finish](#what-i-did-not-finish)

---

## Getting Started

```bash
# Clone and install
git clone https://github.com/AfricanBongo/wiremit_take_home/
cd wiremit_take_home
flutter pub get

# Generate code (routes, DI, JSON serialization)
dart run build_runner build

# Run the app
flutter run
```

### Running Tests

```bash
# App tests
flutter test

# common_ui package tests
cd packages/common_ui && flutter test
```

CI runs analysis, code generation, golden file updates (for the CI platform), and tests on every push. See [`.github/workflows/ci.yml`](.github/workflows/ci.yml).

---

## Testing Devices & Debug Switches

| Device | Type | Software |
|--------|------|----------|
| iPhone 14 | Simulator | iOS 27.2.1 |
| Android Medium Phone API 35 | Simulator | Android 15 |
| iPhone 15 | Physical | iOS 27.2.1 |
| Samsung Galaxy S24 FE | Physical | Android 17, One UI 9.0 |

### Debug Switches

The debug switches are the icon buttons in the top-right corner of the screen. They toggle error states for the dashboard loading and liveness check failure.

<img src="docs/screenshots/debug-mode.png" alt="Debug Switches" height="200">

- **Dashboard debug switch**: Forces the data load to fail so you can see the error state and retry.
- **Liveness debug switch**: Makes the next liveness check fail immediately so you can see the failure screen and retry flow.


### In-app gallery

> [!IMPORTANT]
> **Component gallery**: Tap the **Profile** tab in the bottom navigation bar to open the in-app component gallery showing each design system component in its states.


---

## Architecture & Patterns

### Design-First Approach

I designed high-fidelity screens in Figma before writing code. Having visual targets up front meant fewer decisions during implementation and tighter adherence to the design system. The Figma file covers light and dark variants, component states, and the two undrawn screens (Card Added, Liveness Failed). I designed those screens myself, but I did use AI to generate components according to my design system to speed up the design process. I used the high fidelity screens as reference during development, making minor UI tweaks in developmetn here and there due to how rendering on actual devices is unlike a canvas.

### Data Flow

```
JSON ─→ DTO ─→ DAO ─→ Repository ─→ Bloc / Cubit ─→ Presentation
```

DTOs map the bundled JSON. DAOs handle persistence (SharedPreferences for settings, the JSON file for customer data). Repositories sit behind abstract interfaces so the app never depends on a concrete data source. Blocs and Cubits hold screen-level state, and the presentation layer uses `BlocBuilder` to rebuild only the widgets that changed.

I used **Cubits** for screens with straightforward state (document capture, liveness check, review & submit, show card details) and a **Bloc** for the dashboard's settings where events are more varied (toggle balance, update identity status, update wallet status).

### UI Architecture (Atomic Design)

```
Tokens ─→ Theme ─→ Atoms ─→ Molecules ─→ Organisms ─→ Pages
```

The design system lives in `packages/common_ui`, isolated from the app. Tokens (`CommonColorTokens`, `CommonDimens`, `CommonTypography`) feed the theme extensions. Atoms are single-purpose widgets: buttons, chips, icons. Molecules combine atoms: `CommonPinput`, `CommonSegmentedControl`, `CommonCameraCaptureButton`. Organisms compose molecules into screen sections: `CommonAmountDisplay`, `CommonPhotoReviewCard`, `CommonDebitCardFull`. I skipped the template layer since it added overhead without payoff at this scale.

### Feature-Based Structure

```
lib/features/
  dashboard/
    bloc/
    model/
    presentation/
    repository/
  debit_card/
    bloc/
    presentation/
  verify_identity/
    bloc/
    model/
    presentation/
    repository/
```

Each feature groups its layers together. I find reading code and tracing bugs easier when the bloc, model, and screen live next to each other instead of scattered across top-level `data/`, `domain/`, `presentation/` folders several directories apart.

### Dependency Injection

`get_it` + `injectable` handle object creation and lifecycle. Repositories are lazy singletons. Blocs are factories. The DI container makes swapping a mock repository for testing or switching a data source a one-line change at the registration site.

`ReviewSubmitCubit` is the one exception: it takes navigation arguments (document path, selfie path, document type) so I create it manually in `wrappedRoute` instead of registering it with injectable.

---

## Privacy

Captured identity images (document photo and selfie) are encrypted before they touch the filesystem.

**Encryption**: AES-256-GCM via the `cryptography` package. Each image is encrypted with a randomly generated 256-bit key. The nonce, ciphertext, and MAC are concatenated into a single `.enc` file stored in the app's temp directory under `identity_verification/`.

**Key storage**: The AES key is stored in `FlutterSecureStorage`, which uses the iOS Keychain and Android EncryptedSharedPreferences. The key never leaves secure storage and is never logged.

**Deletion lifecycle**:
- **On submit**: `ImageSecurityRepository.deleteAll()` wipes all encrypted files, removes the storage directory, and deletes the AES key from secure storage. This runs before the success state is emitted.
- **On abandon**: Same cleanup runs when the user backs out of the document capture screen, so no encrypted files linger after a cancelled verification.

The `ImageSecurityRepository` interface is abstract. The app only knows about `saveEncrypted`, `readDecrypted`, and `deleteAll`. Swapping the encryption scheme (or upgrading to a hardware-backed key on devices that support it) means changing one implementation file.

---

## Performance

- The activity list (1,000 items) uses `ListView.builder` with a fixed-extent delegate, so Flutter builds only the visible tiles plus a small buffer. Scrolling holds 60fps on both test devices.

- I ran a DevTools frame trace in debug mode across a full navigation cycle (dashboard → card details → back → verify identity flow). The first few frames showed raster spikes up to 40ms, which I traced to shader warm-up during first paint, expected behavior in debug builds where `isProfileBuild: false` inflates timings 3-10×. Steady-state rendering settled to P50 build time of 3.73ms and P95 of 5.81ms. 96% of frames rendered under the 16ms threshold.

| Startup Trace | Activity Scrolling Trace |
|--------|------|
| ![Startup Frame Trace](docs/screenshots/startup-trace.png) | ![Scrolling Frame Trace](docs/screenshots/activity-scrolling-trace.png) |


---

## Dependencies

| Package | Purpose | Why This One | Removal Cost |
|---------|---------|-------------|--------------|
| `flutter_bloc` | State management (Bloc + Cubit) | I know it well, it enforces unidirectional data flow, and the Wiremit team lists it as allowed. | High. Rewrite all state management. |
| `auto_route` | Declarative routing with code generation | Type-safe routes, `wrappedRoute` for per-screen DI, `CupertinoRoute` transitions. | Medium. Replace with `GoRouter` or `Navigator 2.0` manual setup. |
| `get_it` + `injectable` | Dependency injection | Service locator with code-gen registration. Less boilerplate than manual setup. | Medium. Manual singleton management and factory constructors. |
| `cryptography` | AES-256-GCM encryption | Pure Dart, no native bridge, supports GCM out of the box. | Low. Replace with `pointycastle` or platform channels. |
| `flutter_secure_storage` | Secure key storage | Wraps Keychain (iOS) and EncryptedSharedPreferences (Android). | Low. Direct platform channel calls. |
| `camera` | Camera preview and capture | Official Flutter camera plugin. Required for document and liveness capture. | High. Would need a different camera plugin or platform channels. |
| `image_picker` | File upload fallback | Lets users pick an existing photo/PDF when camera is unavailable. | Low. Platform channel or `file_picker`. |
| `permission_handler` | `openAppSettings()` | Used only to send users to system settings on permanent camera denial. Camera permissions themselves are handled by the `camera` package. | Low. One platform channel call. |
| `local_auth` | Biometric authentication | Wraps Face ID / fingerprint for "Show details" on the card screen. | Low. Platform channel or skip the feature. |
| `shared_preferences` | Persist settings | Stores balance visibility, wallet status, identity status, theme preference. | Low. Replace with `Hive` or direct `NSUserDefaults` / `SharedPreferences`. |
| `equatable` | Value equality for states | Bloc and Cubit states need value comparison. Equatable removes the boilerplate `==` and `hashCode`. | Low. Write manual overrides. |
| `flutter_svg` | SVG icon rendering | All icons are custom Phosphor SVGs. `flutter_svg` renders them without rasterization. | Medium. Convert SVGs to icon font or PNG assets. |
| `json_annotation` + `json_serializable` | JSON mapping code-gen | Generates `fromJson` / `toJson` for DTOs. Keeps model files clean. | Low. Write manual serialization. |
| `path_provider` | Temp directory access | Needed to write encrypted image files to a known location. | Low. Platform channel for temp path. |
| `intl` | Date/number formatting | Formats activity dates and currency amounts with locale awareness. | Low. Manual formatters. |
| `material_ui` / `cupertino_ui` | Platform widget access | Re-exports for Material and Cupertino widgets used in the design system. | Low. Direct Flutter SDK imports. |

---

## UX Rationale

### Design System

I built a custom design system from three sources, taking what each does best.

- **Tailwind's token system** gave me the color scale. Each hue has 11 stops (50-950), so generating semantic tokens (primary, surface, error) for light and dark from the same base palette is straightforward. I use this token structure on cross-platform projects because it transfers between web and mobile without friction. Tailwind's component system is web-first though, so I left it out for layout.

- **Material Design** provided the component behavior layer: state management patterns, elevation, touch feedback. Users recognize these interactions from the Android apps they use daily. I dropped Material's ripple/splash system because it adds visual noise and makes the UI feel like stock Android.

- **Apple's HIG** guided interactions and layout. The camera permission flow, the progressive disclosure in identity verification, the restrained use of motion (200ms ease-out, with reduced-motion support). HIG is strong on information architecture and sparing animation. Its component catalog is limited though, so I designed the custom pieces myself.

### Palette

![Palette](docs/screenshots/palette-new.png)

- Jade green (`#2F6D2C` light primary, `#95D392` dark primary) chosen for Wiremit's fintech context: green signals financial trust and growth. The 11-stop scale from Tailwind's token model gives me a full spectrum for surfaces, borders, states, and text. Neutrals carry a slight warm tint (`#FDFFF7` base) to avoid the clinical feel of pure grey.

- I checked contrast in Figma using the Contrast Checker plugin. All text/background pairs meet WCAG AA (4.5:1 for body text, 3:1 for large text). Dark mode uses lighter green tones against `#10120A` backgrounds to maintain the same contrast ratios.

### Principles Applied

- **Gestalt proximity and similarity**: The verify-identity alert sits inside the debit card container on the dashboard. Users see it in context with their card rather than as a disconnected banner. Transaction list tiles group icon, name, amount, and status chip using consistent spacing so the eye scans without reading.
- **Fitts's law**: Send and Deposit buttons sit in the thumb zone on the dashboard. The capture button on the camera screen is 64px and centered at the bottom. All touch targets meet 48×48 minimum.
- **Hick's law**: Document type selection uses a segmented control with three options (Passport, National ID, Licence) instead of a dropdown. Fewer choices, faster decision.
- **Progressive disclosure**: Card details are masked by default. The liveness flow reveals one prompt at a time. Capture tips appear on the document screen only while the camera is active.
- **Jakob's law**: Navigation follows standard iOS patterns (CupertinoRoute transitions, back swipe, modal presentation for wallet flow) because Wiremit's users expect their phone to behave like their phone.

### Designing for Trust

1. **Dashboard:** Balance shows "Updated just now" with a refresh icon so users know the number is live, and the verify-identity alert sits inside the card container with a red shield icon, tying it to the card it unlocks rather than floating as a disconnected banner.

2. **Card Details:** The card renders as a near-realistic bank card (chip, gradient, Visa logo in standard positions) so the screen feels like the plastic in your pocket, and Freeze sits as the first action button with visual weight matching its security priority.

3. **Selfie Check:** Completed checks turn green with checkmarks so progress is visible during a tense flow, the face oval has a green arc for continuous "I see you" feedback, and "Good light, no glasses or hat" sets users up to pass before they can fail.

4. **Error Messages:** say what went wrong and what to do next. "Liveness check timed out" explains the 30-second limit and advises better lighting. The wrong-OTP flow gives three attempts before locking, with a clear count of remaining tries.

### Deliberate Deviation

**Send and Deposit buttons on the dashboard**: The wireframe omits these. I added them because Wiremit is a remittance app, sending money is the core function. Placing these buttons prominently matches Wiremit's stated value of speed and convenience. Users can initiate their primary task from the first screen.

### Apps I Aspire to Match

1. [**Wise**](https://apps.apple.com/app/wise-ex-transferwise/id612261027) (formerly TransferWise): Straightforward flows, no unnecessary screens between intent and action. Their design system feels youthful without being playful, a tone that works for financial apps. Performance is tight: no jank on the transfer flow, and transaction details load with company logos and auto-categorization so users digest information at a glance. I borrowed their philosophy of minimizing screens-to-task-completion.

2. [**Kraken**](https://apps.apple.com/app/kraken-buy-crypto-bitcoin/id1481947260): A crypto exchange that makes complex financial concepts approachable. Their trading screens present candlestick charts and order books with large, legible UI that beginners can parse. Buy and sell buttons stay visible on every screen. I took from this the idea of keeping core actions (Send, Deposit) on the dashboard at all times.

### Form vs Function Trade-offs

- **The debit card mimics a physical card**: chip, Wiremit branding, Visa logo, cardholder name and expiry in their real positions. A flat container with text would work, but it wouldn't feel like your card. I exported the card artwork as SVG from Figma, placed it in a Stack, and aligned the details on top. CustomPainter could do it too, but the SVG approach gave me pixel-accurate results without the overhead.
- **Activity list tiles show status chips only for non-success transactions** (pending, failed, cancelled). Completed transactions display no chip. Removing the success chip reduces visual noise on a 1,000-item list where most transactions succeed. See [DECISIONS.md, 12/12/26 1:03PM](DECISIONS.md).
- **Balance area uses a soft green surface card instead of a plain background**. The tinted surface looks polished and groups the balance section visually, but it reduces contrast between the card and the page background. I traded contrast for visual cohesion because the balance text itself (dark on light green) still passes AA.

---

## Add to Wallet

### Apple Wallet (iOS)
- Uses the official "Add to Apple Wallet" badge from [Apple's Wallet guidelines](https://developer.apple.com/wallet/add-to-apple-wallet-guidelines/).
- In dark mode, a 1px border stroke is applied to the badge as instructed by the guidelines.

### Google Wallet (Android)
- Uses the official "Add to Google Wallet" button from [Google's brand guidelines](https://developers.google.com/wallet/generic/resources/brand-guidelines).

The wallet flow is simulated with dialogs (no PassKit/Google Pay SDK integration). Any 6-digit OTP is accepted except `000000`, which triggers a failure state. Three wrong entries lock the flow. Card eligibility is mocked as always eligible. The dashboard and card details screens update to show "In Apple Wallet" or "In Google Wallet" after successful provisioning.

---

## Assumptions

- No backend exists, so submission sets identity status directly to `verified` (skipping `inReview`) and updates the dashboard via `SettingsBloc`.
- The liveness check simulates face detection with timed delays (3.5s per check, 5 checks, 30s timeout). No ML model runs.
- 1,000 seeded activity items use round cashout-friendly amounts, a Pareto recipient distribution (~5 core family at ~50% of transactions, ~15 extended at ~30%, ~80 occasional at ~20%), and one pending transaction (the most recent) since older ones would have settled.
- The balance of $1,240.50 includes a $150.50 deposit (the 50 cents comes from FX conversion rounding).
- Camera fallback: When no camera is available (simulator), a placeholder image is shown so the flow can still be completed.
- Theme follows the system setting with persistence in SharedPreferences for override.

---

## What I Would Do Next

- Flesh out interaction states: cover more error and failure paths with recovery flows.
- Build an activity screen with at-a-glance stats (total sent/received, monthly breakdown) alongside the full transaction list.
- Write unit tests for the liveness check sequence (pass, timeout, fail).
- Add accessibility audits for text scaling up to 200%.
- Build out skeleton loading states for Flow B screens.
- Integration test the full Flow A and Flow B end-to-end.

---

## What I Did Not Finish

- **Accessibility**: Semantic labels are in place and layouts are responsive, but I did not test text scaling at 200% across all screens.
- **Liveness unit tests**: No unit test coverage for the liveness check cubit (pass/timeout/fail sequences).
