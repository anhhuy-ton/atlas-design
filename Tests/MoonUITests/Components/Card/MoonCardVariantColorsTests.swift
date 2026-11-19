import SwiftUI
import Testing
@testable import MoonUI

struct MoonCardVariantColorsTests {
    private let colors = MoonColorScheme.oceanDepthsLight

    @Test func elevatedUsesLowContainerAndLevelOne() {
        #expect(MoonCardVariant.elevated.containerColor(in: colors) == colors.surfaceContainerLow)
        #expect(MoonCardVariant.elevated.borderColor(in: colors) == .clear)
        #expect(MoonCardVariant.elevated.elevation == \MoonElevation.level1)
    }

    @Test func filledUsesHighestContainer() {
        #expect(MoonCardVariant.filled.containerColor(in: colors) == colors.surfaceContainerHighest)
        #expect(MoonCardVariant.filled.elevation == \MoonElevation.level0)
    }

    @Test func outlinedUsesSurfaceWithOutlineVariantBorder() {
        #expect(MoonCardVariant.outlined.containerColor(in: colors) == colors.surface)
        #expect(MoonCardVariant.outlined.borderColor(in: colors) == colors.outlineVariant)
    }
}
