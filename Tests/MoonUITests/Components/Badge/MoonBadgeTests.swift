import SwiftUI
import Testing
@testable import MoonUI

struct MoonBadgeTests {
    private let colors = MoonTheme.standard.colors(for: .light)

    @Test func hidesCountAtZeroOrBelow() {
        #expect(MoonBadge.countText(0) == nil)
        #expect(MoonBadge.countText(-2) == nil)
    }

    @Test func capsCountAboveNinetyNine() {
        #expect(MoonBadge.countText(7) == "7")
        #expect(MoonBadge.countText(99) == "99")
        #expect(MoonBadge.countText(100) == "99+")
    }

    @Test func tonesPairTextWithMatchingFill() {
        #expect(MoonBadgeTone.neutral.foregroundColor(in: colors) == colors.secondaryLabel)
        #expect(MoonBadgeTone.neutral.backgroundColor(in: colors) == colors.secondaryFill)
        #expect(MoonBadgeTone.tint.backgroundColor(in: colors) == colors.tintFill)
        #expect(MoonBadgeTone.destructive.foregroundColor(in: colors) == colors.destructive)
        #expect(MoonBadgeTone.destructive.backgroundColor(in: colors) == colors.destructiveFill)
    }
}
