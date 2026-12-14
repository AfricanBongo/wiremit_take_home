# AI Usage Log
- OpenCode, Claude models and Copilot Auto-completion for boilerplate code generation
- Figma AI for screen creation automation

Format:

```markdown
## Focus area, e.g. Design, Flow A, Flow B, Tests, (group all logs entries under a similar focus area)
- Which tool or model was used, for what, and what was changed
```

## Theme / Design Tokens
- Claude (OpenCode) — translated Figma design-token exports into the `common_ui` theme package: color tokens, typography tokens, spacing tokens, semantic palette, color/text `ThemeExtension`s, and exhaustive light/dark `ThemeData` in `common_theme.dart`.

## Mock Data
- Claude (OpenCode) — generated seeded `customer_data.json` with 1,000 activity records using Shona, Ndebele, Greek and British names.

## Data, Domain, and Repository Layers
- Claude (OpenCode) — generated `CardModel`, `SettingsModel` and `UserModel` following the pattern I established in `ActivityItemModel`.
- Claude (OpenCode) — rewrote `SettingsDaoSpImpl` to use `async*` stream so late subscribers always receive the current value before future updates.

## Icons
- GPT-6.2 Sol (OpenCode) renamed the Phosphor SVGs and built and exported `CommonIcon` and `CommonIcons` using my guidance and template code.
