import SwiftUI
import Testing
@testable import MoonUI

struct MoonThemeTests {
    @Test func defaultEnvironmentThemeIsStandard() {
        #expect(EnvironmentValues().moonTheme == .standard)
    }

    @Test func standardThemeUsesAccentColorAndSystemStatus() {
        #expect(MoonTheme.standard.tint == .accentColor)
        #expect(MoonTheme.standard.onTint == .white)
        #expect(MoonTheme.standard.status == .system)
    }

    @Test func injectedThemeReplacesDefault() {
        var environment = EnvironmentValues()
        environment.moonTheme = .oceanDepths

        #expect(environment.moonColors.tint == MoonTheme.oceanDepths.tint)
    }

    @Test func tintFillIsSofterInLightThanDark() {
        let light = MoonTheme.standard.colors(for: .light)
        let dark = MoonTheme.standard.colors(for: .dark)

        #expect(light.tintFill == Color.accentColor.opacity(0.15))
        #expect(dark.tintFill == Color.accentColor.opacity(0.22))
    }

    @Test func statusFillsFollowStatusColors() {
        let colors = MoonTheme.standard.colors(for: .light)

        #expect(colors.destructive == MoonStatusColors.system.destructive)
        #expect(colors.destructiveFill == MoonStatusColors.system.destructive.opacity(0.15))
    }

    @Test func scrimIsDarkerInDarkAppearance() {
        #expect(MoonTheme.standard.colors(for: .light).scrim == Color.black.opacity(0.4))
        #expect(MoonTheme.standard.colors(for: .dark).scrim == Color.black.opacity(0.6))
    }

    @Test func resolvedColorsFollowEnvironmentAppearance() {
        var environment = EnvironmentValues()
        environment.colorScheme = .dark

        #expect(environment.moonColors == MoonTheme.standard.colors(for: .dark))
    }
}
