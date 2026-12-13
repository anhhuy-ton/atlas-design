import SwiftUI

public extension EnvironmentValues {
    var msTheme: MSTheme {
        get { self[MSThemeKey.self] }
        set { self[MSThemeKey.self] = newValue }
    }

    var msColors: MSColors {
        msTheme.colors(for: colorScheme)
    }
}
