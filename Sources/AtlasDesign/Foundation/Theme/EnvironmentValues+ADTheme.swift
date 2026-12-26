import SwiftUI

public extension EnvironmentValues {
    var adTheme: ADTheme {
        get { self[ADThemeKey.self] }
        set { self[ADThemeKey.self] = newValue }
    }

    var adColors: ADColors {
        adTheme.colors(for: colorScheme)
    }
}
