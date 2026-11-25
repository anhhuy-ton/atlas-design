import SwiftUI
import Testing
@testable import MoonUI

struct MoonButtonVariantColorsTests {
    private let colors = MoonTheme.standard.colors(for: .light)

    @Test func prominentFillsWithTint() {
        #expect(MoonButtonVariant.prominent.containerColor(in: colors, role: nil, isEnabled: true) == colors.tint)
        #expect(MoonButtonVariant.prominent.contentColor(in: colors, role: nil, isEnabled: true) == colors.onTint)
    }

    @Test func borderedUsesTintFill() {
        #expect(MoonButtonVariant.bordered.containerColor(in: colors, role: nil, isEnabled: true) == colors.tintFill)
        #expect(MoonButtonVariant.bordered.contentColor(in: colors, role: nil, isEnabled: true) == colors.tint)
    }

    @Test func plainHasNoBackground() {
        #expect(MoonButtonVariant.plain.containerColor(in: colors, role: nil, isEnabled: true) == .clear)
        #expect(MoonButtonVariant.plain.contentColor(in: colors, role: nil, isEnabled: true) == colors.tint)
    }

    @Test func destructiveRoleSwapsTintForDestructive() {
        #expect(MoonButtonVariant.prominent.containerColor(in: colors, role: .destructive, isEnabled: true) == colors.destructive)
        #expect(MoonButtonVariant.bordered.containerColor(in: colors, role: .destructive, isEnabled: true) == colors.destructiveFill)
        #expect(MoonButtonVariant.plain.contentColor(in: colors, role: .destructive, isEnabled: true) == colors.destructive)
        #expect(MoonButtonVariant.prominent.contentColor(in: colors, role: .destructive, isEnabled: true) == colors.onStatus)
    }

    @Test func cancelRoleKeepsTint() {
        #expect(MoonButtonVariant.prominent.containerColor(in: colors, role: .cancel, isEnabled: true) == colors.tint)
    }

    @Test func disabledUsesNeutralColors() {
        for variant in MoonButtonVariant.allCases {
            #expect(variant.contentColor(in: colors, role: nil, isEnabled: false) == colors.tertiaryLabel)
        }
        #expect(MoonButtonVariant.prominent.containerColor(in: colors, role: nil, isEnabled: false) == colors.quaternaryFill)
        #expect(MoonButtonVariant.bordered.containerColor(in: colors, role: .destructive, isEnabled: false) == colors.quaternaryFill)
        #expect(MoonButtonVariant.plain.containerColor(in: colors, role: nil, isEnabled: false) == .clear)
    }
}
