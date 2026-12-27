# AtlasDesign Specs

The visual and API spec for AtlasDesign 3.0. `Docs/intents.md` says why AtlasDesign exists; `CLAUDE.md` holds the coding rules. Where this file and the current code disagree, this file is the target.

## Direction

AtlasDesign is native iOS with a warm, friendly voice. It feels like a well-made Apple utility app (Settings, Reminders, Files) that has a bit more color and softness.

- **Native first.** System controls, system colors, San Francisco, SF Symbols, system navigation and sheets. AtlasDesign draws a component only when iOS does not ship one.
- **Warmth comes from a few deliberate places**, never from restyling native controls:
  1. SF Pro Rounded on display text (`largeTitle` through `title3`).
  2. Colored icon tiles in list rows (`ADIconTile`).
  3. Soft tint fills (`tintFill`) on bordered buttons, selected chips, tinted cards and banners.
  4. Gentle spring motion when things appear.
  5. Initials avatars on soft tint.
  6. Continuous corners everywhere.
- **shadcn/ui is dropped as a reference.** No outlined inputs with focus rings, no web-style card stacks, no hover states.
- **No haptics.** Apps add them when they need them.

## Theme

An app's identity is its tint and, optionally, its status and neutral colors (labels, backgrounds, separators). Fills, typography and metrics are shared and not themable.

```swift
public struct ADTheme: Sendable, Equatable {
    public let tint: Color
    public let onTint: Color
    public let neutral: ADNeutralColors
    public let status: ADStatusColors
    public let spacing: ADSpacing
    public let shapes: ADShapes
    public let elevation: ADElevation
    public let interaction: ADInteraction
    public let stroke: ADStroke
    public let motion: ADMotion
}
```

- `tint` must be a dynamic color with light and dark values (an asset catalog color or `Color(light:dark:)`). Default: `Color.accentColor`, so an app's `AccentColor` asset works with no setup.
- `onTint` is the content color on solid tint. Default white. Apps with a light tint (yellow, mint) set it to black.
- `.adTheme(_:)` injects the theme into the environment **and** applies `.tint(theme.tint)`, so native controls (Toggle, Slider, Picker, DatePicker, ProgressView, links) pick up the brand with no wrappers.
- `ADTheme.standard` uses the defaults. `ADTheme.oceanDepths` becomes a tint-only example (teal `#1F6B6B` light, `#85D3D2` dark).
- `neutral` defaults to `.system`. A theme that replaces it gives every role a light and a dark value, and `label` and `secondaryLabel` must pass 4.5:1 on every background and grouped background.
- `ADTheme.midnight` has its own neutrals, from Xcode's editor themes: Midnight in dark (black page, `#141414` cards, tint `#786DFF`), Default (Light) in light (`#F5F5F5` page, white cards) with the tint `#543FE4`.
- A native `List` draws its own page and row backgrounds. With a theme that replaces `neutral`, hide the list background, use `groupedBackground` behind it and `secondaryGroupedBackground` for the rows.

## Color

Apple semantic names. By default neutrals map to UIKit dynamic system colors, so Dark Mode and Increase Contrast work without extra values.

`ADColors` is read from the environment (`@Environment(\.adColors)`) and addressed by key path: `.adForeground(\.secondaryLabel)`.

| Group | Roles | Source |
|---|---|---|
| Tint | `tint`, `onTint`, `tintFill` | theme; `tintFill` is tint at 15% (light) / 22% (dark) |
| Labels | `label`, `secondaryLabel`, `tertiaryLabel`, `quaternaryLabel` | theme `ADNeutralColors`; defaults `UIColor.label` … |
| Backgrounds | `background`, `secondaryBackground`, `tertiaryBackground` | theme; defaults `systemBackground` … |
| Grouped backgrounds | `groupedBackground`, `secondaryGroupedBackground`, `tertiaryGroupedBackground` | theme; defaults `systemGroupedBackground` … |
| Fills | `fill`, `secondaryFill`, `tertiaryFill`, `quaternaryFill` | `systemFill` … |
| Separators | `separator`, `opaqueSeparator` | theme; defaults `UIColor.separator`, `UIColor.opaqueSeparator` |
| Status | `success`, `warning`, `destructive`, `info` | theme `ADStatusColors`; defaults `systemGreen`, `systemOrange`, `systemRed`, `systemBlue` |
| On status | `onStatus` | white, for content on solid status colors |
| Status fills | `successFill`, `warningFill`, `destructiveFill`, `infoFill` | status color at the `tintFill` opacities |
| Overlay | `scrim` | black at 40% (light) / 60% (dark) |

`colors.softFill(_:)` applies the same opacity as `tintFill` to any color; avatars use it for their initials background.

Rules:

- Tint marks what is interactive or selected. It is not decoration for headers or backgrounds; `tintFill` is the warm surface tint.
- Text uses only label roles, `tint`, `onTint`, or a status color.
- Screens with lists or cards sit on `groupedBackground`; content containers use `secondaryGroupedBackground`.

### Icon tile colors

`ADIconTileColor` is the one place the full system hue set is exposed: `red, orange, yellow, green, mint, teal, cyan, blue, indigo, purple, pink, brown, gray`, each mapped to the matching `UIColor.system*`. Used only by `ADIconTile` and `ADAvatar`.

## Typography

Apple text styles, San Francisco only, always through `Font.system(_ style:design:weight:)` so Dynamic Type works without scaled metrics.

`ADTextStyle` is an enum:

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

- Apply with `.adTextStyle(.body)` or `.adTextStyle(.body, weight: .semibold)`. No custom sizes, tracking or line heights.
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

`ADInteraction` replaces `ADStateLayer`. Hover, focus-layer and drag opacities are removed.

| Token | Value | Use |
|---|---|---|
| `pressedOpacity` | 0.7 | content and fill while pressed, like native buttons |
| `pressedScale` | 0.97 | tappable cards, tiles and chips (`ADPressableButtonStyle`) |

- Disabled controls use colors, not opacity: content `tertiaryLabel`, solid fills `quaternaryFill`, tint fills `quaternaryFill`.
- Focused text fields show a `stroke.thick` border in `tint`.

## Stroke

| Token | Value | Use |
|---|---|---|
| `hairline` | 1 / display scale | separators drawn by AtlasDesign |
| `thin` | 1 | progress pass mark, avatar ring |
| `thick` | 2 | focused text field border |

## Motion

| Token | Value | Use |
|---|---|---|
| `press` | easeOut 0.12s | press feedback |
| `standard` | spring 0.35s, bounce 0 | state changes, layout changes |
| `playful` | spring 0.45s, bounce 0.2 | toasts, chips and badges appearing |
| `pulse` | easeInOut 1s, repeating | `.adPlaceholder` loading pulse; skipped with Reduce Motion |

- Every token is read through `motion.animation(_:reduceMotion:)`. With Reduce Motion on, `press` returns `nil`, and `standard` and `playful` return a 0.2s easeInOut used only for opacity, never for movement or scale.
- Navigation, sheets and alerts use system transitions only.

## Iconography

- SF Symbols only. No bundled icon sets.
- `ADIcon(systemName:)` sizes with the surrounding text style and `Image.Scale` (`small`, `medium`, `large`). `ADIconSize` and fixed point sizes are removed. Default weight medium.
- Decorative icons are hidden from VoiceOver; icon-only buttons need an accessibility label.

## Components

Status: **keep** (API stays, restyle), **change** (API changes), **new**, **removed** (use the native view).

### Actions

**ADButton**, `ADButtonStyle` — change

- Variants (`ADButtonVariant`): `prominent` (solid `tint`, `onTint` text), `bordered` (`tintFill`, `tint` text), `plain` (no background, `tint` text).
- Destructive is a role, not a variant: `ADButtonAction(role: .destructive)` swaps `tint` for `destructive` and `tintFill` for `destructiveFill`.
- Sizes come from SwiftUI `.controlSize`: `small` 34pt (capsule), `regular` 44pt, `large` 50pt. `mini` maps to `small`; `extraLarge` maps to `large`. `ADButtonSize` is removed.
- Shape `medium` for regular and large. A button fills the available width only with `isFullWidth: true` (also on `.ad(_:isFullWidth:)`).
- Optional leading SF Symbol. Loading state shows a `ProgressView` in place of the icon and keeps the width.
- `.buttonStyle(.ad(.bordered))` for raw `Button`s.

**ADButtonAction** — keep. Gains `role: ButtonRole?`.

**ADPressableButtonStyle** — keep. Applies `pressedScale` and `pressedOpacity` with `motion.press`, for tappable cards and tiles.

### Text and icons

**ADText** — keep. `ADText("…", style: .body, color: \.secondaryLabel)`.

**ADIcon** — change (see Iconography).

**ADIconTile** — new. A colored continuous square (29pt at Large, scaled with `@ScaledMetric` relative to `.body`, shape `small`) holding a white SF Symbol. Takes `systemName` and `ADIconTileColor`. Used as the leading view of list rows.

### Lists and containers

Inset grouped lists are the main way to group content. Screens use native `List` with `.listStyle(.insetGrouped)` and native `Section` headers and footers. AtlasDesign does not wrap `List` or `Section`.

**ADListRow** — new. A row for use inside `List`:

- Leading: optional `ADIconTile` or `ADAvatar`.
- Text: `title` (`body`, `label`), optional `subtitle` (`subheadline`, `secondaryLabel`).
- Trailing `ADListRowAccessory`: `none`, `disclosure`, `value(LocalizedStringResource)`, `toggle(Binding<Bool>)`, `badge(Int)`, `checkmark(isSelected: Bool)`.
- Tap action is an optional `action` closure (a row has no title or variant of its own, so `ADButtonAction` does not fit); rows with `disclosure` usually live inside a `NavigationLink`, driven by the coordinator.
- Single and multiple selection use `checkmark` rows. AtlasDesign has no checkbox or radio button.

**ADCard** — change. For standalone summaries outside lists, never as a list replacement.

- Variants (`ADCardVariant`): `grouped` (`secondaryGroupedBackground` on a `groupedBackground` screen), `tinted` (`tintFill`), `material` (`.regularMaterial`, for use over imagery).
- Padding `spacing.medium`, shape `medium`, elevation `none`. `elevated`, `filled` and `outlined` are removed.
- Tappable cards use `ADPressableButtonStyle`.

### Inputs

**ADTextField** — change.

- Label above (`subheadline`, `secondaryLabel`), field, then helper or error text below (`footnote`; error in `destructive` with an `exclamationmark.circle` icon).
- Variants (`ADTextFieldVariant`): `filled` (`tertiaryFill`, shape `medium`, 44pt, for standalone forms) and `plain` (no chrome, for use inside `List` rows, label hidden in favor of the row title). `outlined` is removed.
- Focus: `stroke.thick` border in `tint`. Error: border in `destructive`.
- Passes through native `textContentType`, `keyboardType`, `submitLabel` and secure entry.

**Native controls — no wrappers.** `Toggle` (switch style), `Picker` (segmented, menu, navigation link, inline), `Slider`, `Stepper`, `DatePicker`, `ColorPicker`, `Menu`, `ProgressView`. They take the tint from `.adTheme`. The Gallery shows each inside a `List`.

### Navigation

Native only: `TabView`, `NavigationStack` with toolbar items and large titles on top-level screens, `Menu`, swipe actions, context menus. AtlasDesign ships no custom tab bar or top bar. Navigation itself is the Coordinator's job (see `CLAUDE.md`).

**ADCoordinator** — new (2.0). Navigation state for MVVM-C, no visuals. A coordinator owns a typed stack (`path: [Route]`) and one optional modal (`presentation: ADPresentation<Route>?`), and builds screens in `rootView()` and `destination(for:)`. `ADCoordinatorView` renders it with a native `NavigationStack`, `.sheet` and `.fullScreenCover`. Child flows conform to `ADChildCoordinator`, are kept by the parent's `ADChildCoordinators`, and call `finish()` when done. No tab coordinator yet; apps put one `ADCoordinatorView` per tab inside a native `TabView`.

**ADChip** — new. Capsule, `subheadline` medium, 32pt tall (scaled). Unselected `secondaryFill` with `label` text; selected `tintFill` with `tint` text and an optional leading checkmark. Optional leading SF Symbol. Appears with `motion.playful`. Exposes the selected trait to VoiceOver.

**ADFlowLayout** — keep. Lays out chip groups.

**ADChoiceRow** — new (2.0). One option of a single-choice question: a key (`A`, `B`…) in a circle, the option text (`body`), and a trailing status symbol once revealed. States (`ADChoiceState`): `idle` (`secondaryGroupedBackground`, hairline `separator`), `selected` (`tintFill`, `stroke.thick` `tint`), `correct` (`successFill`, `success`, `checkmark.circle.fill`), `incorrect` (`destructiveFill`, `destructive`, `xmark.circle.fill`), `dimmed` (text in `secondaryLabel`, no opacity). Shape `medium`, `ADPressableButtonStyle`. The app passes the state's VoiceOver value (`stateLabel`); `selected` adds the selected trait.

### Feedback and status

**ADBadge** — new. Two forms: `count(Int)` (capsule, `caption1` semibold, min 20pt, `destructive` fill like iOS app badges; shows `99+` above 99) and `label(LocalizedStringResource, tone:)` (shape `small`, status fill with status text). Tones: `neutral`, `tint`, `success`, `warning`, `destructive`, `info`.

**ADBanner** — new. Inline, in-flow message at the top of a screen or section. Status fill background, status-colored SF Symbol, `subheadline` text in `label`, optional action button (`plain`) and dismiss button. Shape `medium`. Tones as `ADBadge`, without `neutral`.

**ADToast** — change. Transient message floating at the top.

- `.regularMaterial`, shape `large`, elevation `floating`, `spacing.medium` from the safe area.
- Variants (`ADToastVariant`): `standard`, `success`, `warning`, `error`; each sets the leading symbol and its color. Text `subheadline` in `label`.
- Appears with `motion.playful` from the top, swipe up to dismiss, default 4s. Posted to VoiceOver as an announcement.

**ADDialog** — keep, custom-drawn. Same data API and `.adDialog($dialog)` binding.

- Centered, `secondaryGroupedBackground`, shape `extraLarge`, elevation `floating`, over `scrim`.
- Optional leading `ADIconTile`-style symbol, title `title3`, message `body` in `secondaryLabel`, centered.
- Actions stacked vertically, full width: primary `prominent` (or destructive role), secondary `plain`.
- Dismiss by tapping the scrim when `isDismissible`. Focus moves to the dialog for VoiceOver; it is marked modal.

**ADBottomSheet** — keep. Native `.sheet` with autosized `presentationDetents`, visible drag indicator, `presentationCornerRadius(shapes.extraLarge)`.

**ADEmptyState** — change. Built on `ContentUnavailableView`, keeping the custom media view from the current API. Title in `title2`, description `body` in `secondaryLabel`, optional actions (`prominent` then `plain`).

**ADAvatar** — new. Circle with either an app-provided `Image` or initials (`headline`, rounded design) on a `ADIconTileColor` fill at the tint-fill opacity, text in the full hue. Sizes `small` 28, `medium` 40, `large` 64 (scaled). AtlasDesign never loads images.

**Loading placeholder** — new modifier `.adPlaceholder(isActive:)`. Applies `.redacted(reason: .placeholder)` with a slow opacity pulse; static with Reduce Motion. Replaces a skeleton component.

**ADProgressBar** — keep. Capsule track in `quaternaryFill`, fill in `tint` (or a passed key path), 6pt tall, optional pass mark drawn with `stroke.thin` in `secondaryLabel`.

**ADProgressRing** — new (2.0). Circular counterpart of `ADProgressBar`: `quaternaryFill` track, round-capped arc in `tint` (or a passed key path), optional centred content, square, line width scaled with `@ScaledMetric`. Animates with `motion.standard`.

**ADZoomableImage** — new (2.0). Fills its container; pinch 1×–5×, double-tap toggles 2.5×, drag pans only while zoomed so a presenter can still swipe to dismiss at 1×. Reports `isZoomed` through a binding; the app passes the label of the VoiceOver zoom action. Motion follows `motion.standard` and Reduce Motion.

**ADSpinner** — removed. Use `ProgressView()` with `.controlSize`.

## Modifiers

All public modifiers start with `ad`. Styles for native protocols use `.ad…` static members.

| Modifier | Purpose |
|---|---|
| `.adTheme(_:)` | injects theme and colors, applies `.tint` |
| `.adTextStyle(_:weight:)` | text style from the type scale |
| `.adForeground(_:)` | foreground from a `ADColors` key path |
| `.adBackground(_:)` | background from a `ADColors` key path |
| `.adElevation(_:)` | `none` or `floating` shadow |
| `.adPlaceholder(isActive:)` | redacted loading state |
| `.adToast(_:)` | toast overlay from a `Binding<ADToast?>` |
| `.adDialog(_:)` | dialog overlay from a `Binding<ADDialog?>` |
| `.adBottomSheet(isPresented:content:)` | autosizing sheet |
| `.buttonStyle(.ad(_:))`, `.buttonStyle(.adPressable)` | button styles |

`ADScaledTextModifier` is removed; system text styles scale on their own.

## Naming Rules

- Public top-level types start with `AD`. Modifiers start with `ad`.
- Color roles and text styles use Apple's HIG names exactly (`secondaryLabel`, `groupedBackground`, `caption1`). New roles follow the same pattern: `<level><Thing>`, never Material words (`on`, `container`, `surface`, `variant`).
- Scales use t-shirt sizes: `extraSmall, small, medium, large, extraLarge`, plus `none` or `full` where they mean something.
- Control sizes use SwiftUI `ControlSize`, never a AtlasDesign size enum.
- Component options: `MS<Component>Variant` for looks, `MS<Component>Accessory`, `MS<Component>Tone` for status. Enum cases are adjectives or nouns (`prominent`, `checkmark`), not colors.
- Roles (destructive, cancel) use SwiftUI `ButtonRole`, never a variant.
- Data for overlays is a value type (`ADToast`, `ADDialog`) bound with an optional binding.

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
- A theme switcher between `.standard`, `.oceanDepths` and `.midnight`, plus a light/dark toggle.

## Migration to 1.0

One major release with no deprecated aliases.

| Today | 1.0 |
|---|---|
| `ADColorScheme` (36 Material roles, light + dark) | `ADColors` (Apple roles, system neutrals) + theme `tint`, `onTint`, `status` |
| `primary` / `onPrimary` | `tint` / `onTint` |
| `primaryContainer`, `secondaryContainer` | `tintFill` |
| `onSurface`, `onSurfaceVariant` | `label`, `secondaryLabel` |
| `surface`, `background` | `background` or `groupedBackground` |
| `surfaceContainer…` | `secondaryGroupedBackground`, fills |
| `outline`, `outlineVariant` | `separator`, `opaqueSeparator` |
| `error`, `errorContainer` | `destructive`, `destructiveFill` |
| `ADTypography` (15 Material styles) | `ADTextStyle` enum (11 Apple styles) |
| `ADElevation` level0–5 | `none`, `floating` |
| `ADStateLayer` | `ADInteraction` |
| `ADStroke.ring` | `ADStroke.thick` |
| `ADShapes` 4/8/12/16/28 | 6/10/14/22 + `full`, continuous |
| Button `filled, tonal, outlined, text, elevated` | `prominent, bordered, plain` + destructive role |
| `ADButtonSize` | `.controlSize` |
| Card `elevated, filled, outlined` | `grouped, tinted, material` |
| Text field `filled, outlined` | `filled, plain` |
| Toast `standard, error` | `standard, success, warning, error` |
| `ADIconSize` | `Image.Scale` + text style |
| `ADSpinner` | `ProgressView` |
| `ADScaledTextModifier` | removed |

After the migration, update `CLAUDE.md`'s Visual Style and folder notes to match this file.

## Migration to 2.0

One major release with no deprecated aliases.

| 1.x | 2.0 |
|---|---|
| Package and module `MoonUI` (`import MoonUI`) | `MoonStyle` (`import MoonStyle`) |
| Type prefix `Moon` (`MoonButton`, `MoonTheme`) | `MS` (`MSButton`, `MSTheme`) |
| Modifiers and environment values `moon…` (`.moonTheme`, `.moonDialog`, `\.moonTheme`) | `ms…` (`.msTheme`, `.msDialog`, `\.msTheme`) |
| Button style `.moon(_:)` | `.ms(_:)` |

## Migration to 3.0

A rename only: the package became Atlas Design. No deprecated aliases, and no behavior changes.

| 2.x | 3.0 |
|---|---|
| Repository `MoonUI` | `atlas-design` |
| Package and module `MoonStyle` (`import MoonStyle`) | `AtlasDesign` (`import AtlasDesign`) |
| Type prefix `MS` (`MSButton`, `MSTheme`) | `AD` (`ADButton`, `ADTheme`) |
| Modifiers and environment values `ms…` (`.msTheme`, `.msDialog`, `\.msTheme`) | `ad…` (`.adTheme`, `.adDialog`, `\.adTheme`) |
| Button style `.ms(_:)` | `.ad(_:)` |

## Open Questions

- Whether `ADListRow` should also offer a `textField` accessory for inline editing, or leave that to `ADTextField(.plain)` inside a row.
- Whether apps need a third status color set for high-contrast mode, or system colors are enough in practice.
