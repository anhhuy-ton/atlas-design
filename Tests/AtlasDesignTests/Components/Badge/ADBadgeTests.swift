import SwiftUI
import Testing
@testable import AtlasDesign

struct ADBadgeTests {
    private let colors = ADTheme.standard.colors(for: .light)

    @Test func hidesCountAtZeroOrBelow() {
        #expect(ADBadge.countText(0) == nil)
        #expect(ADBadge.countText(-2) == nil)
    }

    @Test func capsCountAboveNinetyNine() {
        #expect(ADBadge.countText(7) == "7")
        #expect(ADBadge.countText(99) == "99")
        #expect(ADBadge.countText(100) == "99+")
    }

    @Test func tonesPairTextWithMatchingFill() {
        #expect(ADBadgeTone.neutral.foregroundColor(in: colors) == colors.secondaryLabel)
        #expect(ADBadgeTone.neutral.backgroundColor(in: colors) == colors.secondaryFill)
        #expect(ADBadgeTone.tint.backgroundColor(in: colors) == colors.tintFill)
        #expect(ADBadgeTone.destructive.foregroundColor(in: colors) == colors.destructive)
        #expect(ADBadgeTone.destructive.backgroundColor(in: colors) == colors.destructiveFill)
    }
}
