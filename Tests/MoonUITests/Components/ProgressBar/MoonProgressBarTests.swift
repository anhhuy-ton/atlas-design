import Testing
@testable import MoonUI

struct MoonProgressBarTests {
    @Test func fractionDividesValueByTotal() {
        #expect(MoonProgressBar.fraction(27, of: 30) == 0.9)
    }

    @Test func fractionIsZeroWhenTotalIsNotPositive() {
        #expect(MoonProgressBar.fraction(5, of: 0) == 0)
        #expect(MoonProgressBar.fraction(5, of: -3) == 0)
    }

    @Test func fractionIsClampedToUnitRange() {
        #expect(MoonProgressBar.fraction(40, of: 30) == 1)
        #expect(MoonProgressBar.fraction(-2, of: 30) == 0)
    }
}
