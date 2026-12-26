# Atlas Design

A native-first SwiftUI design system: Apple's own controls, colors and type, plus the components iOS does not ship. An app changes its look by swapping the theme, not by editing components.

- iOS 17 and later, Swift 6, no dependencies
- Buttons, cards, list rows, text fields, banners, toasts, dialogs, bottom sheets, progress and more
- Dynamic Type, Dark Mode and VoiceOver support
- A small coordinator for MVVM-C navigation

## Install

In Xcode, choose **File → Add Package Dependencies** and enter:

```
https://github.com/anhhuy-ton/atlas-design
```

## Use

```swift
import AtlasDesign
import SwiftUI

struct WelcomeView: View {
    var body: some View {
        VStack {
            ADText("Welcome", style: .title2, weight: .semibold)
            ADButton("Get started", isFullWidth: true) {}
        }
        .padding()
        .adTheme(.standard)
    }
}
```

## Gallery

`Gallery/Gallery.xcodeproj` is an app that shows every component in all its states.

## Documentation

- [Specs](Docs/specs.md): the visual and API spec, and how to move from older versions
- [Intents](Docs/intents.md): why it exists and how decisions are made

Before 3.0 this package was called MoonStyle, and MoonUI before that.
