import SwiftUI
import Testing
@testable import MoonUI

struct MoonTextFieldVariantColorsTests {
    private let colors = MoonTheme.standard.colors(for: .light)

    @Test func filledUsesTertiaryFillAndDimsWhenDisabled() {
        #expect(MoonTextFieldVariant.filled.containerColor(in: colors, isEnabled: true) == colors.tertiaryFill)
        #expect(MoonTextFieldVariant.filled.containerColor(in: colors, isEnabled: false) == colors.quaternaryFill)
    }

    @Test func plainHasNoChrome() {
        #expect(MoonTextFieldVariant.plain.containerColor(in: colors, isEnabled: true) == .clear)
        #expect(MoonTextFieldVariant.plain.borderColor(in: colors, isFocused: true, isError: true) == .clear)
        #expect(!MoonTextFieldVariant.plain.showsLabel)
    }

    @Test func borderShowsFocusInTintAndErrorInDestructive() {
        #expect(MoonTextFieldVariant.filled.borderColor(in: colors, isFocused: false, isError: false) == .clear)
        #expect(MoonTextFieldVariant.filled.borderColor(in: colors, isFocused: true, isError: false) == colors.tint)
        #expect(MoonTextFieldVariant.filled.borderColor(in: colors, isFocused: true, isError: true) == colors.destructive)
    }
}
