import SwiftUI
import Testing
@testable import MoonUI

struct MoonToastVariantColorsTests {
    @Test func standardHasNoDefaultSymbolAndUsesTint() {
        #expect(MoonToastVariant.standard.defaultSystemImage == nil)
        #expect(MoonToastVariant.standard.symbolColor == \MoonColors.tint)
    }

    @Test func statusVariantsUseStatusColors() {
        #expect(MoonToastVariant.success.symbolColor == \MoonColors.success)
        #expect(MoonToastVariant.warning.symbolColor == \MoonColors.warning)
        #expect(MoonToastVariant.error.symbolColor == \MoonColors.destructive)
    }

    @Test func statusVariantsAlwaysCarryASymbol() {
        for variant in [MoonToastVariant.success, .warning, .error] {
            #expect(variant.defaultSystemImage != nil)
        }
    }
}
