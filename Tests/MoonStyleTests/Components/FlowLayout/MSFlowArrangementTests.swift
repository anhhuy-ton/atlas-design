import CoreGraphics
import Testing
@testable import MoonStyle

struct MSFlowArrangementTests {
    private let item = CGSize(width: 40, height: 20)

    @Test func placesItemsOnOneRowWhenTheyFit() {
        let arrangement = MSFlowArrangement(sizes: [item, item], maxWidth: 100, spacing: 8)

        #expect(arrangement.origins == [CGPoint(x: 0, y: 0), CGPoint(x: 48, y: 0)])
        #expect(arrangement.size == CGSize(width: 88, height: 20))
    }

    @Test func wrapsWholeItemsOntoNextRow() {
        let arrangement = MSFlowArrangement(sizes: [item, item, item], maxWidth: 100, spacing: 8)

        #expect(arrangement.origins[2] == CGPoint(x: 0, y: 28))
        #expect(arrangement.size == CGSize(width: 88, height: 48))
    }

    @Test func keepsAnOversizedItemOnItsOwnRow() {
        let wide = CGSize(width: 150, height: 20)

        let arrangement = MSFlowArrangement(sizes: [wide, item], maxWidth: 100, spacing: 8)

        #expect(arrangement.origins == [CGPoint(x: 0, y: 0), CGPoint(x: 0, y: 28)])
    }

    @Test func emptyArrangementHasNoSize() {
        #expect(MSFlowArrangement(sizes: [], maxWidth: 100, spacing: 8).size == .zero)
    }
}
