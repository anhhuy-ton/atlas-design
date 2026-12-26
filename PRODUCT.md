# Product

<!-- impeccable:product-schema 1 -->

## Platform

ios

## Users

The maintainer and the AI coding agents building the maintainer's own iOS apps. The first consuming apps are utility and productivity apps: forms, lists, and settings-heavy screens.

## Product Purpose

AtlasDesign is a SwiftUI design system shared across the maintainer's apps so they look and behave alike without copying code. Success: new screens are built only from AtlasDesign parts and tokens, an app rebrands by swapping its theme, the Gallery app shows every component and state, and agents add components that fit without corrections.

## Positioning

A native-first iOS design system: it leans on system controls, colors, and type, and adds only the warmth and the components iOS does not ship.

## Operating Context

Consumed through Swift Package Manager on semver Git tags. Components are verified in the Gallery app on the iOS Simulator.

## Capabilities and Constraints

- SwiftUI only, iOS 17+, iPhone and iPad. No UIKit wrappers, no other platforms.
- No networking, image loading, persistence, or business logic.
- App-agnostic: no app-specific strings, assets, or routes.
- Coding rules live in `CLAUDE.md`; intent in `Docs/intents.md`; the visual and API spec in `Docs/specs.md`.

## Product Principles

- Native behavior first; iOS conventions win over custom styling.
- Reusable needs go into AtlasDesign right away, kept generic.
- Theme swaps, not component edits, carry an app's identity.
- Every component is visible in the Gallery in all its states.

## Accessibility & Inclusion

Best effort: Dynamic Type, Dark Mode, and VoiceOver labels and traits as the baseline; gaps are fixed as found.
