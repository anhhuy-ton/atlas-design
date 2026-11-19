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

    @Test func outlinedHasOutlineBorderAndNoContainer() {
        #expect(MoonButtonVariant.outlined.hasBorder)
        #expect(!MoonButtonVariant.outlined.hasContainer)
        #expect(MoonButtonVariant.outlined.borderColor(in: colors) == colors.outline)
        #expect(MoonButtonVariant.outlined.contentColor(in: colors) == colors.primary)
    }

    @Test func textHasNoContainerOrBorder() {
        #expect(!MoonButtonVariant.text.hasContainer)
        #expect(!MoonButtonVariant.text.hasBorder)
        #expect(MoonButtonVariant.text.contentColor(in: colors) == colors.primary)
    }

    @Test func onlyElevatedIsRaised() {
        #expect(MoonButtonVariant.elevated.containerColor(in: colors) == colors.surfaceContainerLow)
        #expect(MoonButtonVariant.elevated.elevation == \MoonElevation.level1)
        let flatVariants = MoonButtonVariant.allCases.filter { $0 != .elevated }
        #expect(flatVariants.allSatisfy { $0.elevation == \MoonElevation.level0 })
    }
}
