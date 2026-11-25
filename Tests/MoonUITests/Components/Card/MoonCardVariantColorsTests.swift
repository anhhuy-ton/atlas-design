import SwiftUI
import Testing
@testable import MoonUI

struct MoonCardVariantColorsTests {
    private let colors = MoonTheme.standard.colors(for: .light)

    @Test func elevatedIsBorderedWithShadow() {
        #expect(MoonCardVariant.elevated.containerColor(in: colors) == colors.groupedBackground)
        #expect(MoonCardVariant.elevated.borderColor(in: colors) == colors.separator)
        #expect(MoonCardVariant.elevated.elevation == \MoonElevation.none)
    }

    @Test func filledUsesHighestContainerWithoutBorder() {
        #expect(MoonCardVariant.filled.containerColor(in: colors) == colors.tertiaryFill)
        #expect(MoonCardVariant.filled.borderColor(in: colors) == .clear)
        #expect(MoonCardVariant.filled.elevation == \MoonElevation.none)
    }

    @Test func outlinedIsBorderedWithoutShadow() {
        #expect(MoonCardVariant.outlined.containerColor(in: colors) == colors.groupedBackground)
        #expect(MoonCardVariant.outlined.borderColor(in: colors) == colors.separator)
        #expect(MoonCardVariant.outlined.elevation == \MoonElevation.none)
    }
}
