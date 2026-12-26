import CoreGraphics
import Testing
@testable import AtlasDesign

struct ADFlowArrangementTests {
    private let item = CGSize(width: 40, height: 20)

    @Test func placesItemsOnOneRowWhenTheyFit() {
        let arrangement = ADFlowArrangement(sizes: [item, item], maxWidth: 100, spacing: 8)

        #expect(arrangement.origins == [CGPoint(x: 0, y: 0), CGPoint(x: 48, y: 0)])
        #expect(arrangement.size == CGSize(width: 88, height: 20))
    }

    @Test func wrapsWholeItemsOntoNextRow() {
        let arrangement = ADFlowArrangement(sizes: [item, item, item], maxWidth: 100, spacing: 8)

        #expect(arrangement.origins[2] == CGPoint(x: 0, y: 28))
        #expect(arrangement.size == CGSize(width: 88, height: 48))
    }

    @Test func keepsAnOversizedItemOnItsOwnRow() {
        let wide = CGSize(width: 150, height: 20)

        let arrangement = ADFlowArrangement(sizes: [wide, item], maxWidth: 100, spacing: 8)

        #expect(arrangement.origins == [CGPoint(x: 0, y: 0), CGPoint(x: 0, y: 28)])
    }

    @Test func emptyArrangementHasNoSize() {
        #expect(ADFlowArrangement(sizes: [], maxWidth: 100, spacing: 8).size == .zero)
    }
}
