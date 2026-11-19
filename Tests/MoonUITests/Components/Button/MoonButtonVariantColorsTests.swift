import SwiftUI
import Testing
@testable import MoonUI

struct MoonButtonVariantColorsTests {
    private let colors = MoonColorScheme.oceanDepthsLight

    @Test func filledUsesPrimaryRoles() {
        #expect(MoonButtonVariant.filled.containerColor(in: colors) == colors.primary)
        #expect(MoonButtonVariant.filled.contentColor(in: colors) == colors.onPrimary)
    }

    @Test func tonalUsesSecondaryContainerRoles() {
        #expect(MoonButtonVariant.tonal.containerColor(in: colors) == colors.secondaryContainer)
        #expect(MoonButtonVariant.tonal.contentColor(in: colors) == colors.onSecondaryContainer)
    }

    @Test func outlinedIsNeutralWithOutlineVariantBorder() {
        #expect(MoonButtonVariant.outlined.containerColor(in: colors) == colors.surface)
        #expect(MoonButtonVariant.outlined.contentColor(in: colors) == colors.onSurface)
        #expect(MoonButtonVariant.outlined.borderColor(in: colors) == colors.outlineVariant)
    }

    @Test func textIsGhost() {
        #expect(MoonButtonVariant.text.containerColor(in: colors) == .clear)
        #expect(MoonButtonVariant.text.borderColor(in: colors) == .clear)
        #expect(MoonButtonVariant.text.contentColor(in: colors) == colors.onSurface)
        #expect(MoonButtonVariant.text.elevation == \MoonElevation.level0)
    }

    @Test func elevatedHasTheStrongestShadow() {
        #expect(MoonButtonVariant.elevated.containerColor(in: colors) == colors.surfaceContainerLow)
        #expect(MoonButtonVariant.elevated.elevation == \MoonElevation.level2)
        #expect(MoonButtonVariant.filled.elevation == \MoonElevation.level1)
    }
}
