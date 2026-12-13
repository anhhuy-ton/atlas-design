import Testing
@testable import MoonStyle

struct MSProgressBarTests {
    @Test func fractionDividesValueByTotal() {
        #expect(MSProgressBar.fraction(27, of: 30) == 0.9)
    }

    @Test func fractionIsZeroWhenTotalIsNotPositive() {
        #expect(MSProgressBar.fraction(5, of: 0) == 0)
        #expect(MSProgressBar.fraction(5, of: -3) == 0)
    }

    @Test func fractionIsClampedToUnitRange() {
        #expect(MSProgressBar.fraction(40, of: 30) == 1)
        #expect(MSProgressBar.fraction(-2, of: 30) == 0)
    }
}
