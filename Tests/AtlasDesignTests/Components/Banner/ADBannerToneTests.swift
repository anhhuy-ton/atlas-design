import SwiftUI
import Testing
@testable import AtlasDesign

struct ADBannerToneTests {
    private let colors = ADTheme.standard.colors(for: .light)

    @Test func everyToneHasASymbol() {
        for tone in ADBannerTone.allCases {
            #expect(!tone.defaultSystemImage.isEmpty)
        }
    }

    @Test func tonesUseMatchingSymbolAndFill() {
        #expect(ADBannerTone.warning.symbolColor == \ADColors.warning)
        #expect(ADBannerTone.warning.backgroundColor(in: colors) == colors.warningFill)
        #expect(ADBannerTone.tint.symbolColor == \ADColors.tint)
        #expect(ADBannerTone.tint.backgroundColor(in: colors) == colors.tintFill)
    }
}
