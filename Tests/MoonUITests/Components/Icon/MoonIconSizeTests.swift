import Testing
@testable import MoonUI

struct MoonIconSizeTests {
    @Test func sizesMatchMaterialIconScale() {
        #expect(MoonIconSize.small.points == 18)
        #expect(MoonIconSize.medium.points == 24)
        #expect(MoonIconSize.large.points == 40)
    }
}
