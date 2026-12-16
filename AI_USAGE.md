# AI Usage Log

- GPT and Claude models, Copilot Auto-completion, all for boilerplate code generation and wide
  refactors
- Figma AI for screen creation automation

Format:

```markdown
## Focus area, e.g. Design, Flow A, Flow B, Tests, (group all logs entries under a similar focus area)

- Which tool or model was used, for what, and what was changed
```

## Design System

- Claude (OpenCode) — translated Figma design-token exports into the `common_ui` theme package:
  color tokens, typography tokens, spacing tokens, semantic palette, color/text `ThemeExtension`s,
  and exhaustive light/dark `ThemeData` in `common_theme.dart`.
- Claude (OpenCode) — built `CommonOutlineButton` and `CommonPlainButton` from my
  `CommonPrimaryButton` that I had created as the template, added small/regular sizing with 48px
  minimum touch targets.
- GPT-6.2 Sol (OpenCode) — renamed the Phosphor SVGs and built and exported `CommonIcon` and
  `CommonIcons` using my guidance and template code.
- Claude (OpenCode) — built `CommonSkeleton` loader with a 200ms fade-in reveal, `CommonAnim` design
  tokens, and wired skeletons into the dashboard.

## Data, Domain, and Repository Layers

- Claude (OpenCode) — generated seeded `customer_data.json` with 1,000 activity records using Shona,
  Ndebele, Greek and British names.
- Claude (OpenCode) — generated `CardModel`, `SettingsModel` and `UserModel` following the pattern I
  established in `ActivityItemModel`.
- Claude (OpenCode) — rewrote `SettingsDaoSpImpl` to use `async*` stream so late subscribers always
  receive the current value before future updates.

## Tests

- Claude (OpenCode) — generated boilerplate for widget tests (dashboard screen and add-to-wallet
  flow) including mock setup with mocktail, and golden test for `CommonAmountDisplay` in light and
  dark themes.

## Flow B

- Claude (OpenCode) — generated boilerplate for cubits, states, models, and
  `ImageSecurityRepository` (AES-GCM encryption) for the identity verification flow, following
  patterns established in Flow A's `OtpVerificationCubit` and `ShowDetailsCubit`.
- Claude (OpenCode) — generated boilerplate and did refactoring for verify document, liveness check, and review & submit
  screens, including camera lifecycle management, permission handling, and navigation wiring between
  screens.

# Documentation
- Claude (OpenCode) - restructured the list of packages used in README.md into a neater table
