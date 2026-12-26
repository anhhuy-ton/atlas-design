import SwiftUI
import Testing
@testable import AtlasDesign

struct ADThemeTests {
    @Test func defaultEnvironmentThemeIsStandard() {
        #expect(EnvironmentValues().adTheme == .standard)
    }

    @Test func standardThemeUsesAccentColorAndSystemStatus() {
        #expect(ADTheme.standard.tint == .accentColor)
        #expect(ADTheme.standard.onTint == .white)
        #expect(ADTheme.standard.status == .system)
    }

    @Test func injectedThemeReplacesDefault() {
        var environment = EnvironmentValues()
        environment.adTheme = .oceanDepths

        #expect(environment.adColors.tint == ADTheme.oceanDepths.tint)
    }

    @Test func tintFillIsSofterInLightThanDark() {
        let light = ADTheme.standard.colors(for: .light)
        let dark = ADTheme.standard.colors(for: .dark)

        #expect(light.tintFill == Color.accentColor.opacity(0.15))
        #expect(dark.tintFill == Color.accentColor.opacity(0.22))
    }

    @Test func statusFillsFollowStatusColors() {
        let colors = ADTheme.standard.colors(for: .light)

        #expect(colors.destructive == ADStatusColors.system.destructive)
        #expect(colors.destructiveFill == ADStatusColors.system.destructive.opacity(0.15))
    }

    @Test func scrimIsDarkerInDarkAppearance() {
        #expect(ADTheme.standard.colors(for: .light).scrim == Color.black.opacity(0.4))
        #expect(ADTheme.standard.colors(for: .dark).scrim == Color.black.opacity(0.6))
    }

    @Test func resolvedColorsFollowEnvironmentAppearance() {
        var environment = EnvironmentValues()
        environment.colorScheme = .dark

        #expect(environment.adColors == ADTheme.standard.colors(for: .dark))
    }
}
