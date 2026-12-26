import Testing
@testable import AtlasDesign

struct ADProgressBarTests {
    @Test func fractionDividesValueByTotal() {
        #expect(ADProgressBar.fraction(27, of: 30) == 0.9)
    }

    @Test func fractionIsZeroWhenTotalIsNotPositive() {
        #expect(ADProgressBar.fraction(5, of: 0) == 0)
        #expect(ADProgressBar.fraction(5, of: -3) == 0)
    }

    @Test func fractionIsClampedToUnitRange() {
        #expect(ADProgressBar.fraction(40, of: 30) == 1)
        #expect(ADProgressBar.fraction(-2, of: 30) == 0)
    }
}
