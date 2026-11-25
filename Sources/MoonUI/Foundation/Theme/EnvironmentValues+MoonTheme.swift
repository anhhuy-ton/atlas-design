import SwiftUI

public extension EnvironmentValues {
    var moonTheme: MoonTheme {
        get { self[MoonThemeKey.self] }
        set { self[MoonThemeKey.self] = newValue }
    }

    var moonColors: MoonColors {
        moonTheme.colors(for: colorScheme)
    }
}
