# MoonUI Specs

The visual and API spec for MoonUI 1.0. `Docs/intents.md` says why MoonUI exists; `CLAUDE.md` holds the coding rules. Where this file and the current code disagree, this file is the target.

## Direction

MoonUI 1.0 is native iOS with a warm, friendly voice. It feels like a well-made Apple utility app (Settings, Reminders, Files) that has a bit more color and softness.

- **Native first.** System controls, system colors, San Francisco, SF Symbols, system navigation and sheets. MoonUI draws a component only when iOS does not ship one.
- **Warmth comes from a few deliberate places**, never from restyling native controls:
  1. SF Pro Rounded on display text (`largeTitle` through `title3`).
  2. Colored icon tiles in list rows (`MoonIconTile`).
  3. Soft tint fills (`tintFill`) on bordered buttons, selected chips, tinted cards and banners.
  4. Gentle spring motion when things appear.
  5. Initials avatars on soft tint.
  6. Continuous corners everywhere.
- **shadcn/ui is dropped as a reference.** No outlined inputs with focus rings, no web-style card stacks, no hover states.
- **No haptics.** Apps add them when they need them.

## Theme

An app's identity is its tint and, optionally, its status colors. Neutrals, typography and metrics are shared and not themable.

```swift
public struct MoonTheme: Sendable, Equatable {
    public let tint: Color
    public let onTint: Color
    public let status: MoonStatusColors
    public let spacing: MoonSpacing
    public let shapes: MoonShapes
    public let elevation: MoonElevation
    public let interaction: MoonInteraction
    public let stroke: MoonStroke
    public let motion: MoonMotion
}
```

- `tint` must be a dynamic color with light and dark values (an asset catalog color or `Color(light:dark:)`). Default: `Color.accentColor`, so an app's `AccentColor` asset works with no setup.
- `onTint` is the content color on solid tint. Default white. Apps with a light tint (yellow, mint) set it to black.
- `.moonTheme(_:)` injects the theme into the environment **and** applies `.tint(theme.tint)`, so native controls (Toggle, Slider, Picker, DatePicker, ProgressView, links) pick up the brand with no wrappers.
- `MoonTheme.standard` uses the defaults. `MoonTheme.oceanDepths` becomes a tint-only example (teal `#1F6B6B` light, `#85D3D2` dark).

## Color

Apple semantic names. Neutrals map to UIKit dynamic system colors, so Dark Mode and Increase Contrast work without extra values.

`MoonColors` is read from the environment (`@Environment(\.moonColors)`) and addressed by key path: `.moonForeground(\.secondaryLabel)`.

| Group | Roles | Source |
|---|---|---|
| Tint | `tint`, `onTint`, `tintFill` | theme; `tintFill` is tint at 15% (light) / 22% (dark) |
| Labels | `label`, `secondaryLabel`, `tertiaryLabel`, `quaternaryLabel` | `UIColor.label` … |
| Backgrounds | `background`, `secondaryBackground`, `tertiaryBackground` | `systemBackground` … |
| Grouped backgrounds | `groupedBackground`, `secondaryGroupedBackground`, `tertiaryGroupedBackground` | `systemGroupedBackground` … |
| Fills | `fill`, `secondaryFill`, `tertiaryFill`, `quaternaryFill` | `systemFill` … |
| Separators | `separator`, `opaqueSeparator` | `separator`, `opaqueSeparator` |
| Status | `success`, `warning`, `destructive`, `info` | theme `MoonStatusColors`; defaults `systemGreen`, `systemOrange`, `systemRed`, `systemBlue` |
| On status | `onStatus` | white, for content on solid status colors |
| Status fills | `successFill`, `warningFill`, `destructiveFill`, `infoFill` | status color at the `tintFill` opacities |
| Overlay | `scrim` | black at 40% (light) / 60% (dark) |

`colors.softFill(_:)` applies the same opacity as `tintFill` to any color; avatars use it for their initials background.

Rules:

- Tint marks what is interactive or selected. It is not decoration for headers or backgrounds; `tintFill` is the warm surface tint.
- Text uses only label roles, `tint`, `onTint`, or a status color.
- Screens with lists or cards sit on `groupedBackground`; content containers use `secondaryGroupedBackground`.

### Icon tile colors

`MoonIconTileColor` is the one place the full system hue set is exposed: `red, orange, yellow, green, mint, teal, cyan, blue, indigo, purple, pink, brown, gray`, each mapped to the matching `UIColor.system*`. Used only by `MoonIconTile` and `MoonAvatar`.

## Typography

Apple text styles, San Francisco only, always through `Font.system(_ style:design:weight:)` so Dynamic Type works without scaled metrics.

`MoonTextStyle` is an enum:

| Case | SwiftUI style | Design | Default weight | Size at Large |
|---|---|---|---|---|
| `largeTitle` | `.largeTitle` | rounded | bold | 34 |
| `title1` | `.title` | rounded | bold | 28 |
| `title2` | `.title2` | rounded | bold | 22 |
| `title3` | `.title3` | rounded | semibold | 20 |
| `headline` | `.headline` | default | semibold | 17 |
| `body` | `.body` | default | regular | 17 |
| `callout` | `.callout` | default | regular | 16 |
| `subheadline` | `.subheadline` | default | regular | 15 |
| `footnote` | `.footnote` | default | regular | 13 |
| `caption1` | `.caption` | default | regular | 12 |
| `caption2` | `.caption2` | default | regular | 11 |

- Apply with `.moonTextStyle(.body)` or `.moonTextStyle(.body, weight: .semibold)`. No custom sizes, tracking or line heights.
- `caption1` is named after the HIG, not SwiftUI's `.caption`.
- Native navigation titles keep the system font; rounded display text is for in-content headings, empty states and dialogs.
- Buttons use `headline` (regular and large) or `subheadline` semibold (small).

## Spacing

T-shirt names on a 4pt grid. Values unchanged from today.

| Token | Value | Typical use |
|---|---|---|
| `extraSmall` | 4 | icon to label, tight stacks |
| `small` | 8 | inside a control, between chips |
| `medium` | 16 | screen margins, card padding, between controls |
| `large` | 24 | between groups of content |
| `extraLarge` | 32 | between major sections, empty state padding |

List row padding comes from the native `List`, not these tokens.

## Shapes

All corners use `RoundedRectangle(cornerRadius:style: .continuous)`.

| Token | Value | Use |
|---|---|---|
| `none` | 0 | |
| `small` | 6 | icon tiles, badges with text, small chips |
| `medium` | 10 | buttons, text fields, cards, banners |
| `large` | 14 | toasts, large cards |
| `extraLarge` | 22 | dialogs, bottom sheet corners |
| `full` | capsule | chips, count badges, progress bars, small buttons. Not a CGFloat: components draw `Capsule()` |

## Elevation

Depth comes from grouped backgrounds and system materials. Two levels only.

| Token | Value | Use |
|---|---|---|
| `none` | no shadow | everything in-flow: cards, lists, buttons |
| `floating` | black, radius 16, y 4, opacity 0.12 (light) / 0.32 (dark) | things that float above content: toast, dialog |

Floating surfaces use `.regularMaterial` (toast) or `secondaryGroupedBackground` (dialog). No hand-made blur.

## Interaction

`MoonInteraction` replaces `MoonStateLayer`. Hover, focus-layer and drag opacities are removed.

| Token | Value | Use |
|---|---|---|
| `pressedOpacity` | 0.7 | content and fill while pressed, like native buttons |
| `pressedScale` | 0.97 | tappable cards, tiles and chips (`MoonPressableButtonStyle`) |

- Disabled controls use colors, not opacity: content `tertiaryLabel`, solid fills `quaternaryFill`, tint fills `quaternaryFill`.
- Focused text fields show a `stroke.thick` border in `tint`.

## Stroke

| Token | Value | Use |
|---|---|---|
| `hairline` | 1 / display scale | separators drawn by MoonUI |
| `thin` | 1 | progress pass mark, avatar ring |
| `thick` | 2 | focused text field border |

## Motion

| Token | Value | Use |
|---|---|---|
| `press` | easeOut 0.12s | press feedback |
| `standard` | spring 0.35s, bounce 0 | state changes, layout changes |
| `playful` | spring 0.45s, bounce 0.2 | toasts, chips and badges appearing |
| `pulse` | easeInOut 1s, repeating | `.moonPlaceholder` loading pulse; skipped with Reduce Motion |

- Every token is read through `motion.animation(_:reduceMotion:)`. With Reduce Motion on, `press` returns `nil`, and `standard` and `playful` return a 0.2s easeInOut used only for opacity, never for movement or scale.
- Navigation, sheets and alerts use system transitions only.

## Iconography

- SF Symbols only. No bundled icon sets.
- `MoonIcon(systemName:)` sizes with the surrounding text style and `Image.Scale` (`small`, `medium`, `large`). `MoonIconSize` and fixed point sizes are removed. Default weight medium.
- Decorative icons are hidden from VoiceOver; icon-only buttons need an accessibility label.

## Components

Status: **keep** (API stays, restyle), **change** (API changes), **new**, **removed** (use the native view).

### Actions

**MoonButton**, `MoonButtonStyle` — change

- Variants (`MoonButtonVariant`): `prominent` (solid `tint`, `onTint` text), `bordered` (`tintFill`, `tint` text), `plain` (no background, `tint` text).
- Destructive is a role, not a variant: `MoonButtonAction(role: .destructive)` swaps `tint` for `destructive` and `tintFill` for `destructiveFill`.
- Sizes come from SwiftUI `.controlSize`: `small` 34pt (capsule), `regular` 44pt, `large` 50pt. `mini` maps to `small`; `extraLarge` maps to `large`. `MoonButtonSize` is removed.
- Shape `medium` for regular and large. A button fills the available width only with `isFullWidth: true` (also on `.moon(_:isFullWidth:)`).
- Optional leading SF Symbol. Loading state shows a `ProgressView` in place of the icon and keeps the width.
- `.buttonStyle(.moon(.bordered))` for raw `Button`s.

**MoonButtonAction** — keep. Gains `role: ButtonRole?`.

**MoonPressableButtonStyle** — keep. Applies `pressedScale` and `pressedOpacity` with `motion.press`, for tappable cards and tiles.

### Text and icons

**MoonText** — keep. `MoonText("…", style: .body, color: \.secondaryLabel)`.

**MoonIcon** — change (see Iconography).

**MoonIconTile** — new. A colored continuous square (29pt at Large, scaled with `@ScaledMetric` relative to `.body`, shape `small`) holding a white SF Symbol. Takes `systemName` and `MoonIconTileColor`. Used as the leading view of list rows.

### Lists and containers

Inset grouped lists are the main way to group content. Screens use native `List` with `.listStyle(.insetGrouped)` and native `Section` headers and footers. MoonUI does not wrap `List` or `Section`.

**MoonListRow** — new. A row for use inside `List`:

- Leading: optional `MoonIconTile` or `MoonAvatar`.
- Text: `title` (`body`, `label`), optional `subtitle` (`subheadline`, `secondaryLabel`).
- Trailing `MoonListRowAccessory`: `none`, `disclosure`, `value(LocalizedStringResource)`, `toggle(Binding<Bool>)`, `badge(Int)`, `checkmark(isSelected: Bool)`.
- Tap action is an optional `action` closure (a row has no title or variant of its own, so `MoonButtonAction` does not fit); rows with `disclosure` usually live inside a `NavigationLink`, driven by the coordinator.
- Single and multiple selection use `checkmark` rows. MoonUI has no checkbox or radio button.

**MoonCard** — change. For standalone summaries outside lists, never as a list replacement.

- Variants (`MoonCardVariant`): `grouped` (`secondaryGroupedBackground` on a `groupedBackground` screen), `tinted` (`tintFill`), `material` (`.regularMaterial`, for use over imagery).
- Padding `spacing.medium`, shape `medium`, elevation `none`. `elevated`, `filled` and `outlined` are removed.
- Tappable cards use `MoonPressableButtonStyle`.

### Inputs

**MoonTextField** — change.

- Label above (`subheadline`, `secondaryLabel`), field, then helper or error text below (`footnote`; error in `destructive` with an `exclamationmark.circle` icon).
- Variants (`MoonTextFieldVariant`): `filled` (`tertiaryFill`, shape `medium`, 44pt, for standalone forms) and `plain` (no chrome, for use inside `List` rows, label hidden in favor of the row title). `outlined` is removed.
- Focus: `stroke.thick` border in `tint`. Error: border in `destructive`.
- Passes through native `textContentType`, `keyboardType`, `submitLabel` and secure entry.

**Native controls — no wrappers.** `Toggle` (switch style), `Picker` (segmented, menu, navigation link, inline), `Slider`, `Stepper`, `DatePicker`, `ColorPicker`, `Menu`, `ProgressView`. They take the tint from `.moonTheme`. The Gallery shows each inside a `List`.

### Navigation

Native only: `TabView`, `NavigationStack` with toolbar items and large titles on top-level screens, `Menu`, swipe actions, context menus. MoonUI ships no custom tab bar or top bar. Navigation itself is the Coordinator's job (see `CLAUDE.md`).

**MoonChip** — new. Capsule, `subheadline` medium, 32pt tall (scaled). Unselected `secondaryFill` with `label` text; selected `tintFill` with `tint` text and an optional leading checkmark. Optional leading SF Symbol. Appears with `motion.playful`. Exposes the selected trait to VoiceOver.

**MoonFlowLayout** — keep. Lays out chip groups.

**MoonChoiceRow** — new (1.1). One option of a single-choice question: a key (`A`, `B`…) in a circle, the option text (`body`), and a trailing status symbol once revealed. States (`MoonChoiceState`): `idle` (`secondaryGroupedBackground`, hairline `separator`), `selected` (`tintFill`, `stroke.thick` `tint`), `correct` (`successFill`, `success`, `checkmark.circle.fill`), `incorrect` (`destructiveFill`, `destructive`, `xmark.circle.fill`), `dimmed` (text in `secondaryLabel`, no opacity). Shape `medium`, `MoonPressableButtonStyle`. The app passes the state's VoiceOver value (`stateLabel`); `selected` adds the selected trait.

### Feedback and status

**MoonBadge** — new. Two forms: `count(Int)` (capsule, `caption1` semibold, min 20pt, `destructive` fill like iOS app badges; shows `99+` above 99) and `label(LocalizedStringResource, tone:)` (shape `small`, status fill with status text). Tones: `neutral`, `tint`, `success`, `warning`, `destructive`, `info`.

**MoonBanner** — new. Inline, in-flow message at the top of a screen or section. Status fill background, status-colored SF Symbol, `subheadline` text in `label`, optional action button (`plain`) and dismiss button. Shape `medium`. Tones as `MoonBadge`, without `neutral`.

**MoonToast** — change. Transient message floating at the top.

- `.regularMaterial`, shape `large`, elevation `floating`, `spacing.medium` from the safe area.
- Variants (`MoonToastVariant`): `standard`, `success`, `warning`, `error`; each sets the leading symbol and its color. Text `subheadline` in `label`.
- Appears with `motion.playful` from the top, swipe up to dismiss, default 4s. Posted to VoiceOver as an announcement.

**MoonDialog** — keep, custom-drawn. Same data API and `.moonDialog($dialog)` binding.

- Centered, `secondaryGroupedBackground`, shape `extraLarge`, elevation `floating`, over `scrim`.
- Optional leading `MoonIconTile`-style symbol, title `title3`, message `body` in `secondaryLabel`, centered.
- Actions stacked vertically, full width: primary `prominent` (or destructive role), secondary `plain`.
- Dismiss by tapping the scrim when `isDismissible`. Focus moves to the dialog for VoiceOver; it is marked modal.

**MoonBottomSheet** — keep. Native `.sheet` with autosized `presentationDetents`, visible drag indicator, `presentationCornerRadius(shapes.extraLarge)`.

**MoonEmptyState** — change. Built on `ContentUnavailableView`, keeping the custom media view from the current API. Title in `title2`, description `body` in `secondaryLabel`, optional actions (`prominent` then `plain`).

**MoonAvatar** — new. Circle with either an app-provided `Image` or initials (`headline`, rounded design) on a `MoonIconTileColor` fill at the tint-fill opacity, text in the full hue. Sizes `small` 28, `medium` 40, `large` 64 (scaled). MoonUI never loads images.

**Loading placeholder** — new modifier `.moonPlaceholder(isActive:)`. Applies `.redacted(reason: .placeholder)` with a slow opacity pulse; static with Reduce Motion. Replaces a skeleton component.

**MoonProgressBar** — keep. Capsule track in `quaternaryFill`, fill in `tint` (or a passed key path), 6pt tall, optional pass mark drawn with `stroke.thin` in `secondaryLabel`.

**MoonProgressRing** — new (1.1). Circular counterpart of `MoonProgressBar`: `quaternaryFill` track, round-capped arc in `tint` (or a passed key path), optional centred content, square, line width scaled with `@ScaledMetric`. Animates with `motion.standard`.

**MoonZoomableImage** — new (1.1). Fills its container; pinch 1×–5×, double-tap toggles 2.5×, drag pans only while zoomed so a presenter can still swipe to dismiss at 1×. Reports `isZoomed` through a binding; the app passes the label of the VoiceOver zoom action. Motion follows `motion.standard` and Reduce Motion.

**MoonSpinner** — removed. Use `ProgressView()` with `.controlSize`.

## Modifiers

All public modifiers start with `moon`. Styles for native protocols use `.moon…` static members.

| Modifier | Purpose |
|---|---|
| `.moonTheme(_:)` | injects theme and colors, applies `.tint` |
| `.moonTextStyle(_:weight:)` | text style from the type scale |
| `.moonForeground(_:)` | foreground from a `MoonColors` key path |
| `.moonBackground(_:)` | background from a `MoonColors` key path |
| `.moonElevation(_:)` | `none` or `floating` shadow |
| `.moonPlaceholder(isActive:)` | redacted loading state |
| `.moonToast(_:)` | toast overlay from a `Binding<MoonToast?>` |
| `.moonDialog(_:)` | dialog overlay from a `Binding<MoonDialog?>` |
| `.moonBottomSheet(isPresented:content:)` | autosizing sheet |
| `.buttonStyle(.moon(_:))`, `.buttonStyle(.moonPressable)` | button styles |

`MoonScaledTextModifier` is removed; system text styles scale on their own.

## Naming Rules

- Public top-level types start with `Moon`. Modifiers start with `moon`.
- Color roles and text styles use Apple's HIG names exactly (`secondaryLabel`, `groupedBackground`, `caption1`). New roles follow the same pattern: `<level><Thing>`, never Material words (`on`, `container`, `surface`, `variant`).
- Scales use t-shirt sizes: `extraSmall, small, medium, large, extraLarge`, plus `none` or `full` where they mean something.
- Control sizes use SwiftUI `ControlSize`, never a MoonUI size enum.
- Component options: `Moon<Component>Variant` for looks, `Moon<Component>Accessory`, `Moon<Component>Tone` for status. Enum cases are adjectives or nouns (`prominent`, `checkmark`), not colors.
- Roles (destructive, cancel) use SwiftUI `ButtonRole`, never a variant.
- Data for overlays is a value type (`MoonToast`, `MoonDialog`) bound with an optional binding.

## Accessibility

Best effort, with this baseline for every component:

- Text uses the type scale, so it follows Dynamic Type. Fixed sizes (tiles, avatars, chips) use `@ScaledMetric`. Rows and banners wrap text instead of truncating at accessibility sizes.
- Every tappable element is at least 44×44pt, including small buttons and chips (padding the hit area when the visual is smaller).
- Status is never color-only: badges, banners, toasts and errors carry a symbol or text.
- VoiceOver: icon-only controls have labels; selection uses the selected trait; dialogs are modal; toasts are announced.
- Light, Dark and Increase Contrast are checked in the Gallery. System colors cover neutrals; an app's tint must pass 4.5:1 against `background` for text and against `onTint` for prominent buttons.

## Gallery

- One screen per component showing every variant, size, role and state (default, pressed, disabled, loading, error, selected).
- A **Native Controls** screen showing tinted `Toggle`, `Picker` styles, `Slider`, `Stepper`, `DatePicker` and `ProgressView` in a `List`.
- A **Tokens** screen showing colors (light and dark), the type scale, spacing, shapes, elevation and motion.
- A theme switcher between `.standard` and `.oceanDepths`, plus a light/dark toggle.

## Migration to 1.0

One major release with no deprecated aliases.

| Today | 1.0 |
|---|---|
| `MoonColorScheme` (36 Material roles, light + dark) | `MoonColors` (Apple roles, system neutrals) + theme `tint`, `onTint`, `status` |
| `primary` / `onPrimary` | `tint` / `onTint` |
| `primaryContainer`, `secondaryContainer` | `tintFill` |
| `onSurface`, `onSurfaceVariant` | `label`, `secondaryLabel` |
| `surface`, `background` | `background` or `groupedBackground` |
| `surfaceContainer…` | `secondaryGroupedBackground`, fills |
| `outline`, `outlineVariant` | `separator`, `opaqueSeparator` |
| `error`, `errorContainer` | `destructive`, `destructiveFill` |
| `MoonTypography` (15 Material styles) | `MoonTextStyle` enum (11 Apple styles) |
| `MoonElevation` level0–5 | `none`, `floating` |
| `MoonStateLayer` | `MoonInteraction` |
| `MoonStroke.ring` | `MoonStroke.thick` |
| `MoonShapes` 4/8/12/16/28 | 6/10/14/22 + `full`, continuous |
| Button `filled, tonal, outlined, text, elevated` | `prominent, bordered, plain` + destructive role |
| `MoonButtonSize` | `.controlSize` |
| Card `elevated, filled, outlined` | `grouped, tinted, material` |
| Text field `filled, outlined` | `filled, plain` |
| Toast `standard, error` | `standard, success, warning, error` |
| `MoonIconSize` | `Image.Scale` + text style |
| `MoonSpinner` | `ProgressView` |
| `MoonScaledTextModifier` | removed |

After the migration, update `CLAUDE.md`'s Visual Style and folder notes to match this file.

## Open Questions

- Whether `MoonListRow` should also offer a `textField` accessory for inline editing, or leave that to `MoonTextField(.plain)` inside a row.
- Whether apps need a third status color set for high-contrast mode, or system colors are enough in practice.
