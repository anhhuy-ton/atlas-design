import SwiftUI
import Testing
@testable import MoonUI

struct MoonButtonVariantColorsTests {
    private let colors = MoonTheme.standard.colors(for: .light)

    @Test func filledUsesPrimaryRoles() {
        #expect(MoonButtonVariant.filled.containerColor(in: colors) == colors.tint)
        #expect(MoonButtonVariant.filled.contentColor(in: colors) == colors.onTint)
    }

    @Test func tonalUsesSecondaryContainerRoles() {
        #expect(MoonButtonVariant.tonal.containerColor(in: colors) == colors.tintFill)
        #expect(MoonButtonVariant.tonal.contentColor(in: colors) == colors.tint)
    }

    @Test func outlinedIsNeutralWithOutlineVariantBorder() {
        #expect(MoonButtonVariant.outlined.containerColor(in: colors) == colors.groupedBackground)
        #expect(MoonButtonVariant.outlined.contentColor(in: colors) == colors.label)
        #expect(MoonButtonVariant.outlined.borderColor(in: colors) == colors.separator)
    }

    @Test func textIsGhost() {
        #expect(MoonButtonVariant.text.containerColor(in: colors) == .clear)
        #expect(MoonButtonVariant.text.borderColor(in: colors) == .clear)
        #expect(MoonButtonVariant.text.contentColor(in: colors) == colors.label)
        #expect(MoonButtonVariant.text.elevation == \MoonElevation.none)
    }

    @Test func elevatedHasTheStrongestShadow() {
        #expect(MoonButtonVariant.elevated.containerColor(in: colors) == colors.secondaryBackground)
        #expect(MoonButtonVariant.elevated.elevation == \MoonElevation.none)
        #expect(MoonButtonVariant.filled.elevation == \MoonElevation.none)
    }
}
