import SwiftUI
import Testing
@testable import MoonStyle

struct MSBannerToneTests {
    private let colors = MSTheme.standard.colors(for: .light)

    @Test func everyToneHasASymbol() {
        for tone in MSBannerTone.allCases {
            #expect(!tone.defaultSystemImage.isEmpty)
        }
    }

    @Test func tonesUseMatchingSymbolAndFill() {
        #expect(MSBannerTone.warning.symbolColor == \MSColors.warning)
        #expect(MSBannerTone.warning.backgroundColor(in: colors) == colors.warningFill)
        #expect(MSBannerTone.tint.symbolColor == \MSColors.tint)
        #expect(MSBannerTone.tint.backgroundColor(in: colors) == colors.tintFill)
    }
}
