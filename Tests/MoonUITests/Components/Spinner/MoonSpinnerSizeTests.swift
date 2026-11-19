import Testing
@testable import MoonUI

struct MoonSpinnerSizeTests {
    @Test func diametersGrowWithSize() {
        #expect(MoonSpinnerSize.small.diameter == 24)
        #expect(MoonSpinnerSize.medium.diameter == 48)
        #expect(MoonSpinnerSize.large.diameter == 64)
    }

    @Test func lineWidthFitsInsideDiameter() {
        #expect(MoonSpinnerSize.allCases.allSatisfy { $0.lineWidth * 2 < $0.diameter })
    }
}
