# MoonUI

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
xcodebuild -scheme MoonUI -destination 'platform=iOS Simulator,name=iPhone 17' build test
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
Sources/MoonUI/
├── Foundation/
│   ├── Tokens/          Color, Typography, Shape, Spacing, Elevation, State, Stroke (Material 3 names)
│   └── Theme/           MoonTheme, theme EnvironmentKey, View+MoonTheme
├── Components/
│   ├── Button/          MoonButton, MoonButtonStyle, MoonButtonVariant, MoonButtonSize, MoonButtonAction
│   ├── Text/
│   ├── TextField/
│   ├── Icon/
│   ├── Card/
│   ├── Spinner/
│   ├── EmptyState/
│   ├── Toast/           MoonToast data, view, modifier, View+MoonToast
│   ├── Dialog/          MoonDialog data, view, modifier, View+MoonDialog
│   └── BottomSheet/     autosizing sheet container, modifier, View+MoonBottomSheet
├── Modifiers/           reusable ViewModifiers and their View extensions
├── Coordinator/         Coordinator, CoordinatorView, Presentation types
├── Extensions/          TypeName+Feature.swift for Foundation/SwiftUI types
└── Resources/           assets, declared in Package.swift resources
Tests/MoonUITests/       mirrors Sources/MoonUI folder by folder
Gallery/                 iOS showcase app, depends on MoonUI as a local package
├── project.yml          XcodeGen spec; Gallery.xcodeproj is generated from it
└── Sources/
    ├── App/             GalleryApp, GalleryRootView
    ├── Navigation/      GalleryComponent, GalleryAppearance
    ├── Views/           GalleryScreen, GallerySection
    └── Screens/         ComponentListView, ComponentScreen, Components/<Name>Gallery
```

- One folder per component under `Components/`, holding the view, its style, configuration, variants, and any modifier specific to that component. `Modifiers/` is only for modifiers shared across components.
- No `Utils`, `Helpers`, `Common`, `Shared`, `Misc`, or similar catch-all folders.
- Add a new top-level folder only for a single, clearly named responsibility.
- Tests mirror source paths: `Sources/MoonUI/Coordinator/X.swift` → `Tests/MoonUITests/Coordinator/XTests.swift`.
- Every new component gets a `GalleryComponent` case and a `Screens/Components/<Name>Gallery.swift` screen showing all variants and states. Gallery code follows the same rules as the library.

## Visual Style

- Tokens use Material 3 names (`primary`, `surfaceContainerHigh`, `bodyLarge`, `level2`, ...).
- Components look like shadcn/ui: 8pt rounded rectangles (`shapes.small`) for controls, 12pt (`shapes.medium`) for cards, neutral `outlineVariant` borders, soft shadows, label above inputs, 3pt focus ring (`stroke.ring` at `stateLayer.focusRing`), disabled controls at `stateLayer.disabled` opacity.
- Variant names stay Material: button `filled, tonal, outlined, text, elevated`; card `elevated, filled, outlined`; text field `filled, outlined`.
- Default control height is 44pt (Apple's minimum touch target); buttons also have `small` 36 and `large` 52.

## Components

- Public API takes data and closures only. No ViewModels inside primitives.
- Overlays are data-driven through bindings: `.moonToast($toast)`, `.moonDialog($dialog)`, `.moonBottomSheet(isPresented:)`. Button-like actions use `MoonButtonAction`.
- Read styling from tokens and the theme in `@Environment`.
- Expose customization through style protocols, following the `ButtonStyle` pattern.
- Support Dynamic Type, Dark Mode, and accessibility labels/traits.
- Every component has `#Preview`s covering its variants and states.

## Coordinator (MVVM-C)

- `Coordinator` is a `@MainActor` protocol with an associated `Route: Hashable`.
- Coordinators are `ObservableObject`s holding `@Published` `NavigationPath` and presentation state (sheet, full-screen cover).
- `CoordinatorView` wraps `NavigationStack(path:)` and `navigationDestination(for:)`, and binds presentation state.
- Views never navigate. ViewModels emit intents (closures or Combine publishers) and the coordinator handles them.
- Parents hold child coordinators strongly and remove them when they finish.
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

- Prefix public top-level types with `Moon` (`MoonButton`, `MoonTheme`) to avoid collisions in host apps.
- Follow semantic versioning. Breaking changes require a major version bump.
