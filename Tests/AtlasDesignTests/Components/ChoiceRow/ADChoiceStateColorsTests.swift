import SwiftUI
import Testing
@testable import AtlasDesign

struct ADChoiceStateColorsTests {
    private let colors = ADTheme.standard.colors(for: .light)

    @Test func revealedStatesCarrySymbolsSoStatusIsNotColorOnly() {
        #expect(ADChoiceState.correct.symbol?.name == "checkmark.circle.fill")
        #expect(ADChoiceState.incorrect.symbol?.name == "xmark.circle.fill")
        #expect(ADChoiceState.idle.symbol == nil)
        #expect(ADChoiceState.selected.symbol == nil)
        #expect(ADChoiceState.dimmed.symbol == nil)
    }

    @Test func revealedStatesUseStatusColors() {
        #expect(ADChoiceState.correct.borderColor(in: colors) == colors.success)
        #expect(ADChoiceState.incorrect.borderColor(in: colors) == colors.destructive)
        #expect(ADChoiceState.selected.borderColor(in: colors) == colors.tint)
    }

    @Test func dimmedUsesSecondaryLabelInsteadOfOpacity() {
        #expect(ADChoiceState.dimmed.textColor(in: colors) == colors.secondaryLabel)
        #expect(ADChoiceState.idle.textColor(in: colors) == colors.label)
    }

    @Test func onlyMarkedStatesUseThickBorder() {
        #expect(ADChoiceState.allCases.filter(\.usesThickBorder) == [.selected, .correct, .incorrect])
    }
}
