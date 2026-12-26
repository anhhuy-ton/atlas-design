import SwiftUI
import Testing
@testable import AtlasDesign

struct ADToastVariantColorsTests {
    @Test func standardHasNoDefaultSymbolAndUsesTint() {
        #expect(ADToastVariant.standard.defaultSystemImage == nil)
        #expect(ADToastVariant.standard.symbolColor == \ADColors.tint)
    }

    @Test func statusVariantsUseStatusColors() {
        #expect(ADToastVariant.success.symbolColor == \ADColors.success)
        #expect(ADToastVariant.warning.symbolColor == \ADColors.warning)
        #expect(ADToastVariant.error.symbolColor == \ADColors.destructive)
    }

    @Test func statusVariantsAlwaysCarryASymbol() {
        for variant in [ADToastVariant.success, .warning, .error] {
            #expect(variant.defaultSystemImage != nil)
        }
    }
}
