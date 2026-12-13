import SwiftUI
import Testing
@testable import MoonStyle

struct MSToastVariantColorsTests {
    @Test func standardHasNoDefaultSymbolAndUsesTint() {
        #expect(MSToastVariant.standard.defaultSystemImage == nil)
        #expect(MSToastVariant.standard.symbolColor == \MSColors.tint)
    }

    @Test func statusVariantsUseStatusColors() {
        #expect(MSToastVariant.success.symbolColor == \MSColors.success)
        #expect(MSToastVariant.warning.symbolColor == \MSColors.warning)
        #expect(MSToastVariant.error.symbolColor == \MSColors.destructive)
    }

    @Test func statusVariantsAlwaysCarryASymbol() {
        for variant in [MSToastVariant.success, .warning, .error] {
            #expect(variant.defaultSystemImage != nil)
        }
    }
}
