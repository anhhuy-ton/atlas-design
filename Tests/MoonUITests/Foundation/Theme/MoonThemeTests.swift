import SwiftUI
import Testing
@testable import MoonUI

struct MoonThemeTests {
    @Test func defaultEnvironmentThemeIsOceanDepths() {
        #expect(EnvironmentValues().moonTheme == .oceanDepths)
    }

    @Test func resolvesLightColorSchemeForLightAppearance() {
        var environment = EnvironmentValues()
        environment.colorScheme = .light

        #expect(environment.moonColorScheme == .oceanDepthsLight)
    }

    @Test func resolvesDarkColorSchemeForDarkAppearance() {
        var environment = EnvironmentValues()
        environment.colorScheme = .dark

        #expect(environment.moonColorScheme == .oceanDepthsDark)
    }

    @Test func injectedThemeReplacesDefault() {
        let theme = MoonTheme(lightColorScheme: .oceanDepthsDark, darkColorScheme: .oceanDepthsLight)
        var environment = EnvironmentValues()
        environment.moonTheme = theme
        environment.colorScheme = .light

        #expect(environment.moonColorScheme == .oceanDepthsDark)
    }
}
