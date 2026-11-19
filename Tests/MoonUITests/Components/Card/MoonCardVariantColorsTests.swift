import SwiftUI
import Testing
@testable import MoonUI

struct MoonCardVariantColorsTests {
    private let colors = MoonColorScheme.oceanDepthsLight

    @Test func elevatedIsBorderedWithShadow() {
        #expect(MoonCardVariant.elevated.containerColor(in: colors) == colors.surface)
        #expect(MoonCardVariant.elevated.borderColor(in: colors) == colors.outlineVariant)
        #expect(MoonCardVariant.elevated.elevation == \MoonElevation.level2)
    }

    @Test func filledUsesHighestContainerWithoutBorder() {
        #expect(MoonCardVariant.filled.containerColor(in: colors) == colors.surfaceContainerHighest)
        #expect(MoonCardVariant.filled.borderColor(in: colors) == .clear)
        #expect(MoonCardVariant.filled.elevation == \MoonElevation.level0)
    }

    @Test func outlinedIsBorderedWithoutShadow() {
        #expect(MoonCardVariant.outlined.containerColor(in: colors) == colors.surface)
        #expect(MoonCardVariant.outlined.borderColor(in: colors) == colors.outlineVariant)
        #expect(MoonCardVariant.outlined.elevation == \MoonElevation.level0)
    }
}
