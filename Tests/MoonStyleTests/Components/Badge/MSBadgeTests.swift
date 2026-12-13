import SwiftUI
import Testing
@testable import MoonStyle

struct MSBadgeTests {
    private let colors = MSTheme.standard.colors(for: .light)

    @Test func hidesCountAtZeroOrBelow() {
        #expect(MSBadge.countText(0) == nil)
        #expect(MSBadge.countText(-2) == nil)
    }

    @Test func capsCountAboveNinetyNine() {
        #expect(MSBadge.countText(7) == "7")
        #expect(MSBadge.countText(99) == "99")
        #expect(MSBadge.countText(100) == "99+")
    }

    @Test func tonesPairTextWithMatchingFill() {
        #expect(MSBadgeTone.neutral.foregroundColor(in: colors) == colors.secondaryLabel)
        #expect(MSBadgeTone.neutral.backgroundColor(in: colors) == colors.secondaryFill)
        #expect(MSBadgeTone.tint.backgroundColor(in: colors) == colors.tintFill)
        #expect(MSBadgeTone.destructive.foregroundColor(in: colors) == colors.destructive)
        #expect(MSBadgeTone.destructive.backgroundColor(in: colors) == colors.destructiveFill)
    }
}
