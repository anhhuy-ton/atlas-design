import SwiftUI
import Testing
@testable import MoonUI

struct MoonBannerToneTests {
    private let colors = MoonTheme.standard.colors(for: .light)

    @Test func everyToneHasASymbol() {
        for tone in MoonBannerTone.allCases {
            #expect(!tone.defaultSystemImage.isEmpty)
        }
    }

    @Test func tonesUseMatchingSymbolAndFill() {
        #expect(MoonBannerTone.warning.symbolColor == \MoonColors.warning)
        #expect(MoonBannerTone.warning.backgroundColor(in: colors) == colors.warningFill)
        #expect(MoonBannerTone.tint.symbolColor == \MoonColors.tint)
        #expect(MoonBannerTone.tint.backgroundColor(in: colors) == colors.tintFill)
    }
}
