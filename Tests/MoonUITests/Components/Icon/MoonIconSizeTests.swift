import Testing
@testable import MoonUI

struct MoonIconSizeTests {
    @Test func sizesMatchIconScale() {
        #expect(MoonIconSize.small.points == 16)
        #expect(MoonIconSize.medium.points == 20)
        #expect(MoonIconSize.large.points == 24)
    }
}
