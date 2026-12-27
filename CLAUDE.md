# AtlasDesign

Shared UI library used by multiple apps. Built with SwiftUI and Combine. Provides primitive components, design tokens, theming, and a Coordinator protocol for MVVM-C navigation.

- Platform: iOS 17+ (`platforms: [.iOS(.v17)]` in `Package.swift`)
- Swift 6 language mode, strict concurrency
- No third-party dependencies
- App-agnostic: no app-specific strings, assets, routes, or business logic

## Commands

```bash
swift build
```

```bash
swift test
```

```bash
xcodebuild -scheme AtlasDesign -destination 'platform=iOS Simulator,name=iPhone 17' build test
```

`swift build` targets macOS. Use `xcodebuild` to verify iOS-only APIs.

Gallery app (regenerate the project after adding or removing Gallery files):

```bash
cd Gallery && xcodegen generate
```

```bash
xcodebuild -project Gallery/Gallery.xcodeproj -scheme Gallery -destination 'platform=iOS Simulator,name=iPhone 17' build
```

## Hard Rules

### No comments
- No `//`, `/* */`, `///` doc comments, or `// MARK:`.
- No commented-out code.
- If code needs a comment to be understood, rename or extract until it does not.
- Remove the template comments in `Package.swift` when editing it.

### Clean code
- Small, single-purpose types and functions.
- Names state intent; no abbreviations.
- No force unwrap, `try!`, or `as!`.
- No magic numbers or hard-coded colors/fonts; use design tokens from `Foundation/`.
- No dead code, unused parameters, or unused imports.
- Access control: `private` by default, `internal` when shared inside the module, `public` only for intended API.
- Prefer value types and protocol-oriented design.
- Prefer composition over inheritance.

### Files
- One primary type per file. File name equals type name.
- Extensions go in `TypeName+Feature.swift`.
- `#Preview` blocks live in the same file as the component they preview.

## Folder Structure

Mandatory. Every file belongs to exactly one of these folders.

```
Sources/AtlasDesign/
├── Foundation/
│   ├── Tokens/          Color, Typography, Shape, Spacing, Elevation, Interaction, Stroke, Motion (Apple HIG names)
│   └── Theme/           ADTheme, theme EnvironmentKey, View+ADTheme
├── Components/
│   ├── Button/          ADButton, ADButtonStyle, ADButtonVariant, ADButtonAction
│   ├── Text/
│   ├── TextField/
│   ├── Icon/
│   ├── IconTile/        ADIconTile, ADIconTileColor
│   ├── Card/
│   ├── ListRow/         ADListRow, ADListRowAccessory
│   ├── Avatar/
│   ├── Chip/
│   ├── Badge/
│   ├── Banner/
│   ├── ChoiceRow/       ADChoiceRow, ADChoiceState
│   ├── ProgressBar/
│   ├── ProgressRing/
│   ├── ZoomableImage/
│   ├── FlowLayout/
│   ├── EmptyState/      built on ContentUnavailableView
│   ├── Toast/           ADToast data, view, modifier, View+ADToast
│   ├── Dialog/          ADDialog data, view, modifier, View+ADDialog
│   └── BottomSheet/     autosizing sheet container, modifier, View+ADBottomSheet
├── Modifiers/           reusable ViewModifiers and their View extensions
├── Coordinator/         ADCoordinator, ADCoordinatorView, ADPresentation, ADChildCoordinator(s)
├── Extensions/          TypeName+Feature.swift for Foundation/SwiftUI types
└── Resources/           assets, declared in Package.swift resources
Tests/AtlasDesignTests/       mirrors Sources/AtlasDesign folder by folder
Docs/                    intents.md (why), specs.md (visual and API spec)
Gallery/                 iOS showcase app, depends on AtlasDesign as a local package
├── project.yml          XcodeGen spec; Gallery.xcodeproj is generated from it
└── Sources/
    ├── App/             GalleryApp, GalleryRootView
    ├── Navigation/      GalleryComponent, GalleryAppearance, GalleryTheme
    ├── Views/           GalleryScreen, GallerySection
    └── Screens/         ComponentListView, ComponentScreen, Components/<Name>Gallery
```

- One folder per component under `Components/`, holding the view, its style, configuration, variants, and any modifier specific to that component. `Modifiers/` is only for modifiers shared across components.
- No `Utils`, `Helpers`, `Common`, `Shared`, `Misc`, or similar catch-all folders.
- Add a new top-level folder only for a single, clearly named responsibility.
- Tests mirror source paths: `Sources/AtlasDesign/Coordinator/X.swift` → `Tests/AtlasDesignTests/Coordinator/XTests.swift`.
- Every new component gets a `GalleryComponent` case and a `Screens/Components/<Name>Gallery.swift` screen showing all variants and states. Gallery code follows the same rules as the library.

## Visual Style

`Docs/specs.md` is the full spec and wins over current code; `Docs/intents.md` explains why. Code still on the old Material names is migrating to it in the 1.0 release.

- Native iOS with a warm, friendly voice. Use system controls, colors, San Francisco, SF Symbols, navigation and sheets; draw a component only when iOS does not ship one. shadcn/ui is not a reference.
- Tokens use Apple HIG names: colors `tint`, `onTint`, `tintFill`, `label`, `secondaryLabel`, `background`, `groupedBackground`, `secondaryGroupedBackground`, `fill`, `separator`, `success`, `warning`, `destructive`, `info`; text styles `largeTitle` … `caption2`. Never Material words (`on…`, `container`, `surface`, `variant`).
- Neutral colors are system colors unless the theme sets `neutral` (`ADNeutralColors`). Apps theme only `tint`, `onTint`, status and neutral colors. San Francisco only; display styles (`largeTitle`–`title3`) use the rounded design.
- Scales use t-shirt sizes. Corners are continuous: `small` 6, `medium` 10 (buttons, fields, cards), `large` 14 (toasts), `extraLarge` 22 (dialogs, sheets), `full` capsule.
- Depth comes from grouped backgrounds and materials. Elevation is only `none` or `floating` (toast, dialog).
- Pressed state uses `interaction.pressedOpacity`; tappable cards and tiles also use `pressedScale`. Disabled uses `tertiaryLabel` and `quaternaryFill`, not opacity. Focused text fields get a `stroke.thick` tint border. No hover states.
- Variants: button `prominent, bordered, plain` (destructive is a `ButtonRole`); card `grouped, tinted, material`; text field `filled, plain`.
- Sizes come from SwiftUI `.controlSize`: `small` 34, `regular` 44, `large` 50. Every tap target is at least 44×44pt.
- Inset grouped `List` with `ADListRow` is the main content container; cards are for standalone summaries.
- Wrap no native control (`Toggle`, `Picker`, `Slider`, `Stepper`, `DatePicker`, `ProgressView`); `.adTheme` applies the tint to them.
- Motion: `press`, `standard`, `playful`; all respect Reduce Motion. No haptics.

## Components

- Public API takes data and closures only. No ViewModels inside primitives.
- Overlays are data-driven through bindings: `.adToast($toast)`, `.adDialog($dialog)`, `.adBottomSheet(isPresented:)`. Button-like actions use `ADButtonAction`.
- Read styling from tokens and the theme in `@Environment`.
- Expose customization through style protocols, following the `ButtonStyle` pattern.
- Support Dynamic Type, Dark Mode, and accessibility labels/traits.
- Every component has `#Preview`s covering its variants and states.

## Coordinator (MVVM-C)

- `ADCoordinator` is a `@MainActor` protocol refining `ObservableObject`, with associated `Route: Hashable`, `Root: View` and `Destination: View`.
- Coordinators hold `@Published var path: [Route]` and `@Published var presentation: ADPresentation<Route>?`, and build screens in `rootView()` and `destination(for:)`.
- Navigation goes through the protocol extensions: `push`, `pop`, `popToRoot`, `popTo(_:)`, `setStack(_:)`, `present(_:)`, `dismiss()`.
- `ADPresentation` is `.sheet(Route)` or `.fullScreenCover(Route)`; one modal at a time, and push and modal share one `Route` type.
- `ADCoordinatorView` wraps `NavigationStack(path:)` and `navigationDestination(for:)`, and binds `presentation` to `.sheet` and `.fullScreenCover`.
- Views never navigate. ViewModels emit intents (closures or Combine publishers) and the coordinator handles them.
- Child flows conform to `ADChildCoordinator` and call `finish()`. Parents keep a `let children = ADChildCoordinators()` and call `children.start(child) { ... }`; the child is held strongly until it finishes, then removed before the parent's closure runs.
- A modal with its own stack is a child coordinator whose `ADCoordinatorView` the parent returns from `destination(for:)`.
- The library defines only the navigation infrastructure; apps define their own routes.

## Combine and Concurrency

- State: `ObservableObject` with `@Published`.
- Store subscriptions in `Set<AnyCancellable>`.
- Capture `[weak self]` in `sink` closures.
- Expose publishers as `AnyPublisher` via `eraseToAnyPublisher()`.
- UI-facing types are `@MainActor`. Add `Sendable` conformance where values cross concurrency domains.

## Testing

- Swift Testing: `import Testing`, `@Test`, `#expect`.
- Test coordinator navigation state, presentation state, and token/style logic.

## Public API

- Prefix public top-level types with `AD` (`ADButton`, `ADTheme`) to avoid collisions in host apps.
- Follow semantic versioning. Breaking changes require a major version bump.
