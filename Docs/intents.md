# AtlasDesign Intents

Why AtlasDesign exists, who it serves, and how decisions about it get made. This file records intent. `CLAUDE.md` holds the coding rules; `specs.md` (planned) will hold the visual spec.

Primary readers: the maintainer and the AI coding agents working on this repository.

## Purpose

AtlasDesign lets several of my own apps share one UI so they look and behave alike without copying code between them.

## Consumers

- The first apps are utility and productivity apps: forms, lists, settings-heavy screens.
- Components should be tuned for dense, task-focused screens before content- or media-heavy layouts.

## Theming Model

- Each app ships its own `ADTheme`: tint and optional status and neutral colors.
- Neutral colors come from iOS system colors unless the theme replaces them. Typography (San Francisco), shapes, spacing, elevation, motion, and component structure stay shared across apps.
- A rebrand is done by swapping the theme, not by restyling components.

## Growth Policy

- When an app needs something reusable that AtlasDesign lacks, add it to AtlasDesign right away instead of building it in the app.
- Additions stay app-agnostic: generic names, no app strings, assets, routes, or business logic. Anything app-specific is cut out before it lands.
- Every addition ships with previews, tests where logic exists, and a Gallery screen.

## Roadmap

Next priorities, in no fixed order:

- Form controls: toggle, checkbox, radio, segmented control, slider, stepper.
- List and row components: list rows, section headers, settings-style cells.
- Navigation chrome: tab bar, top bar, menus, chips and tags.
- Feedback and status: badge, banner, skeleton loader, avatar.

## Platform and Behavior

- SwiftUI on iPhone and iPad only.
- Native iOS look and behavior: system controls, colors, type, navigation, and sheets. shadcn/ui is no longer a reference. AtlasDesign draws only what iOS does not ship, and adds warmth through a few deliberate details (see `specs.md`).

## Accessibility

Best effort. Support Dynamic Type, Dark Mode, and VoiceOver labels and traits as the baseline, and fix gaps as they are found rather than blocking a component on a full audit.

## Distribution

- Apps consume AtlasDesign through Swift Package Manager, pinned to semantic-version Git tags.
- Breaking public API changes require a major version bump.

## Non-Goals

- No UIKit support, wrappers, or bridging layers.
- No platforms other than iOS and iPadOS: no macOS, watchOS, tvOS, or visionOS targets.
- No networking, image loading, caching, persistence, or business logic.

## Success Criteria

AtlasDesign is working when:

- New app screens are built only from AtlasDesign components and tokens, with no custom styling.
- Swapping an app's `ADTheme` restyles the whole app.
- The Gallery app shows every component, variant, and state.
- AI agents add components that match the system without needing corrections.

## Look and Feel

Native iOS with a warm, friendly voice. Defined in `specs.md`.
