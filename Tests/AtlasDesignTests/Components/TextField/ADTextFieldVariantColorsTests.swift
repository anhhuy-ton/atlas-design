import SwiftUI
import Testing
@testable import AtlasDesign

struct ADTextFieldVariantColorsTests {
    private let colors = ADTheme.standard.colors(for: .light)

    @Test func filledUsesTertiaryFillAndDimsWhenDisabled() {
        #expect(ADTextFieldVariant.filled.containerColor(in: colors, isEnabled: true) == colors.tertiaryFill)
        #expect(ADTextFieldVariant.filled.containerColor(in: colors, isEnabled: false) == colors.quaternaryFill)
    }

    @Test func plainHasNoChrome() {
        #expect(ADTextFieldVariant.plain.containerColor(in: colors, isEnabled: true) == .clear)
        #expect(ADTextFieldVariant.plain.borderColor(in: colors, isFocused: true, isError: true) == .clear)
        #expect(!ADTextFieldVariant.plain.showsLabel)
    }

    @Test func borderShowsFocusInTintAndErrorInDestructive() {
        #expect(ADTextFieldVariant.filled.borderColor(in: colors, isFocused: false, isError: false) == .clear)
        #expect(ADTextFieldVariant.filled.borderColor(in: colors, isFocused: true, isError: false) == colors.tint)
        #expect(ADTextFieldVariant.filled.borderColor(in: colors, isFocused: true, isError: true) == colors.destructive)
    }
}
