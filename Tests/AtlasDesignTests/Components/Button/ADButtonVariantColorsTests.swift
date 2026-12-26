import SwiftUI
import Testing
@testable import AtlasDesign

struct ADButtonVariantColorsTests {
    private let colors = ADTheme.standard.colors(for: .light)

    @Test func prominentFillsWithTint() {
        #expect(ADButtonVariant.prominent.containerColor(in: colors, role: nil, isEnabled: true) == colors.tint)
        #expect(ADButtonVariant.prominent.contentColor(in: colors, role: nil, isEnabled: true) == colors.onTint)
    }

    @Test func borderedUsesTintFill() {
        #expect(ADButtonVariant.bordered.containerColor(in: colors, role: nil, isEnabled: true) == colors.tintFill)
        #expect(ADButtonVariant.bordered.contentColor(in: colors, role: nil, isEnabled: true) == colors.tint)
    }

    @Test func plainHasNoBackground() {
        #expect(ADButtonVariant.plain.containerColor(in: colors, role: nil, isEnabled: true) == .clear)
        #expect(ADButtonVariant.plain.contentColor(in: colors, role: nil, isEnabled: true) == colors.tint)
    }

    @Test func destructiveRoleSwapsTintForDestructive() {
        #expect(ADButtonVariant.prominent.containerColor(in: colors, role: .destructive, isEnabled: true) == colors.destructive)
        #expect(ADButtonVariant.bordered.containerColor(in: colors, role: .destructive, isEnabled: true) == colors.destructiveFill)
        #expect(ADButtonVariant.plain.contentColor(in: colors, role: .destructive, isEnabled: true) == colors.destructive)
        #expect(ADButtonVariant.prominent.contentColor(in: colors, role: .destructive, isEnabled: true) == colors.onStatus)
    }

    @Test func cancelRoleKeepsTint() {
        #expect(ADButtonVariant.prominent.containerColor(in: colors, role: .cancel, isEnabled: true) == colors.tint)
    }

    @Test func disabledUsesNeutralColors() {
        for variant in ADButtonVariant.allCases {
            #expect(variant.contentColor(in: colors, role: nil, isEnabled: false) == colors.tertiaryLabel)
        }
        #expect(ADButtonVariant.prominent.containerColor(in: colors, role: nil, isEnabled: false) == colors.quaternaryFill)
        #expect(ADButtonVariant.bordered.containerColor(in: colors, role: .destructive, isEnabled: false) == colors.quaternaryFill)
        #expect(ADButtonVariant.plain.containerColor(in: colors, role: nil, isEnabled: false) == .clear)
    }
}
