import SwiftUI
import Testing
@testable import MoonStyle

struct MSThemeTests {
    @Test func defaultEnvironmentThemeIsStandard() {
        #expect(EnvironmentValues().msTheme == .standard)
    }

    @Test func standardThemeUsesAccentColorAndSystemStatus() {
        #expect(MSTheme.standard.tint == .accentColor)
        #expect(MSTheme.standard.onTint == .white)
        #expect(MSTheme.standard.status == .system)
    }

    @Test func injectedThemeReplacesDefault() {
        var environment = EnvironmentValues()
        environment.msTheme = .oceanDepths

        #expect(environment.msColors.tint == MSTheme.oceanDepths.tint)
    }

    @Test func tintFillIsSofterInLightThanDark() {
        let light = MSTheme.standard.colors(for: .light)
        let dark = MSTheme.standard.colors(for: .dark)

        #expect(light.tintFill == Color.accentColor.opacity(0.15))
        #expect(dark.tintFill == Color.accentColor.opacity(0.22))
    }

    @Test func statusFillsFollowStatusColors() {
        let colors = MSTheme.standard.colors(for: .light)

        #expect(colors.destructive == MSStatusColors.system.destructive)
        #expect(colors.destructiveFill == MSStatusColors.system.destructive.opacity(0.15))
    }

    @Test func scrimIsDarkerInDarkAppearance() {
        #expect(MSTheme.standard.colors(for: .light).scrim == Color.black.opacity(0.4))
        #expect(MSTheme.standard.colors(for: .dark).scrim == Color.black.opacity(0.6))
    }

    @Test func resolvedColorsFollowEnvironmentAppearance() {
        var environment = EnvironmentValues()
        environment.colorScheme = .dark

        #expect(environment.msColors == MSTheme.standard.colors(for: .dark))
    }
}
