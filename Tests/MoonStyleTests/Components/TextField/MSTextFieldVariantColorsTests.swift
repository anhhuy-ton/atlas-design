import SwiftUI
import Testing
@testable import MoonStyle

struct MSTextFieldVariantColorsTests {
    private let colors = MSTheme.standard.colors(for: .light)

    @Test func filledUsesTertiaryFillAndDimsWhenDisabled() {
        #expect(MSTextFieldVariant.filled.containerColor(in: colors, isEnabled: true) == colors.tertiaryFill)
        #expect(MSTextFieldVariant.filled.containerColor(in: colors, isEnabled: false) == colors.quaternaryFill)
    }

    @Test func plainHasNoChrome() {
        #expect(MSTextFieldVariant.plain.containerColor(in: colors, isEnabled: true) == .clear)
        #expect(MSTextFieldVariant.plain.borderColor(in: colors, isFocused: true, isError: true) == .clear)
        #expect(!MSTextFieldVariant.plain.showsLabel)
    }

    @Test func borderShowsFocusInTintAndErrorInDestructive() {
        #expect(MSTextFieldVariant.filled.borderColor(in: colors, isFocused: false, isError: false) == .clear)
        #expect(MSTextFieldVariant.filled.borderColor(in: colors, isFocused: true, isError: false) == colors.tint)
        #expect(MSTextFieldVariant.filled.borderColor(in: colors, isFocused: true, isError: true) == colors.destructive)
    }
}
