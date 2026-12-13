import SwiftUI
import Testing
@testable import MoonStyle

struct MSChoiceStateColorsTests {
    private let colors = MSTheme.standard.colors(for: .light)

    @Test func revealedStatesCarrySymbolsSoStatusIsNotColorOnly() {
        #expect(MSChoiceState.correct.symbol?.name == "checkmark.circle.fill")
        #expect(MSChoiceState.incorrect.symbol?.name == "xmark.circle.fill")
        #expect(MSChoiceState.idle.symbol == nil)
        #expect(MSChoiceState.selected.symbol == nil)
        #expect(MSChoiceState.dimmed.symbol == nil)
    }

    @Test func revealedStatesUseStatusColors() {
        #expect(MSChoiceState.correct.borderColor(in: colors) == colors.success)
        #expect(MSChoiceState.incorrect.borderColor(in: colors) == colors.destructive)
        #expect(MSChoiceState.selected.borderColor(in: colors) == colors.tint)
    }

    @Test func dimmedUsesSecondaryLabelInsteadOfOpacity() {
        #expect(MSChoiceState.dimmed.textColor(in: colors) == colors.secondaryLabel)
        #expect(MSChoiceState.idle.textColor(in: colors) == colors.label)
    }

    @Test func onlyMarkedStatesUseThickBorder() {
        #expect(MSChoiceState.allCases.filter(\.usesThickBorder) == [.selected, .correct, .incorrect])
    }
}
