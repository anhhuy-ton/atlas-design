import SwiftUI

public extension EnvironmentValues {
    var moonTheme: MoonTheme {
        get { self[MoonThemeKey.self] }
        set { self[MoonThemeKey.self] = newValue }
    }

    var moonColorScheme: MoonColorScheme {
        moonTheme.colorScheme(for: colorScheme)
    }
}
