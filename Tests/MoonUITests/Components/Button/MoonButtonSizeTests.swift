import Testing
@testable import MoonUI

struct MoonButtonSizeTests {
    @Test func heightsMatchSizeScale() {
        #expect(MoonButtonSize.small.height == 36)
        #expect(MoonButtonSize.medium.height == 44)
        #expect(MoonButtonSize.large.height == 52)
    }

    @Test func paddingGrowsWithSize() {
        #expect(MoonButtonSize.small.horizontalPadding < MoonButtonSize.medium.horizontalPadding)
        #expect(MoonButtonSize.medium.horizontalPadding < MoonButtonSize.large.horizontalPadding)
    }
}
