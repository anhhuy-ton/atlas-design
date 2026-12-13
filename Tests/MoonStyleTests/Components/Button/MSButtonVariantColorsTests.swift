import SwiftUI
import Testing
@testable import MoonStyle

struct MSButtonVariantColorsTests {
    private let colors = MSTheme.standard.colors(for: .light)

    @Test func prominentFillsWithTint() {
        #expect(MSButtonVariant.prominent.containerColor(in: colors, role: nil, isEnabled: true) == colors.tint)
        #expect(MSButtonVariant.prominent.contentColor(in: colors, role: nil, isEnabled: true) == colors.onTint)
    }

    @Test func borderedUsesTintFill() {
        #expect(MSButtonVariant.bordered.containerColor(in: colors, role: nil, isEnabled: true) == colors.tintFill)
        #expect(MSButtonVariant.bordered.contentColor(in: colors, role: nil, isEnabled: true) == colors.tint)
    }

    @Test func plainHasNoBackground() {
        #expect(MSButtonVariant.plain.containerColor(in: colors, role: nil, isEnabled: true) == .clear)
        #expect(MSButtonVariant.plain.contentColor(in: colors, role: nil, isEnabled: true) == colors.tint)
    }

    @Test func destructiveRoleSwapsTintForDestructive() {
        #expect(MSButtonVariant.prominent.containerColor(in: colors, role: .destructive, isEnabled: true) == colors.destructive)
        #expect(MSButtonVariant.bordered.containerColor(in: colors, role: .destructive, isEnabled: true) == colors.destructiveFill)
        #expect(MSButtonVariant.plain.contentColor(in: colors, role: .destructive, isEnabled: true) == colors.destructive)
        #expect(MSButtonVariant.prominent.contentColor(in: colors, role: .destructive, isEnabled: true) == colors.onStatus)
    }

    @Test func cancelRoleKeepsTint() {
        #expect(MSButtonVariant.prominent.containerColor(in: colors, role: .cancel, isEnabled: true) == colors.tint)
    }

    @Test func disabledUsesNeutralColors() {
        for variant in MSButtonVariant.allCases {
            #expect(variant.contentColor(in: colors, role: nil, isEnabled: false) == colors.tertiaryLabel)
        }
        #expect(MSButtonVariant.prominent.containerColor(in: colors, role: nil, isEnabled: false) == colors.quaternaryFill)
        #expect(MSButtonVariant.bordered.containerColor(in: colors, role: .destructive, isEnabled: false) == colors.quaternaryFill)
        #expect(MSButtonVariant.plain.containerColor(in: colors, role: nil, isEnabled: false) == .clear)
    }
}
