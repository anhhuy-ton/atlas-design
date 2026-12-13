import SwiftUI
import Testing
@testable import MoonUI

struct MoonChoiceStateColorsTests {
    private let colors = MoonTheme.standard.colors(for: .light)

    @Test func revealedStatesCarrySymbolsSoStatusIsNotColorOnly() {
        #expect(MoonChoiceState.correct.symbol?.name == "checkmark.circle.fill")
        #expect(MoonChoiceState.incorrect.symbol?.name == "xmark.circle.fill")
        #expect(MoonChoiceState.idle.symbol == nil)
        #expect(MoonChoiceState.selected.symbol == nil)
        #expect(MoonChoiceState.dimmed.symbol == nil)
    }

    @Test func revealedStatesUseStatusColors() {
        #expect(MoonChoiceState.correct.borderColor(in: colors) == colors.success)
        #expect(MoonChoiceState.incorrect.borderColor(in: colors) == colors.destructive)
        #expect(MoonChoiceState.selected.borderColor(in: colors) == colors.tint)
    }

    @Test func dimmedUsesSecondaryLabelInsteadOfOpacity() {
        #expect(MoonChoiceState.dimmed.textColor(in: colors) == colors.secondaryLabel)
        #expect(MoonChoiceState.idle.textColor(in: colors) == colors.label)
    }

    @Test func onlyMarkedStatesUseThickBorder() {
        #expect(MoonChoiceState.allCases.filter(\.usesThickBorder) == [.selected, .correct, .incorrect])
    }
}
