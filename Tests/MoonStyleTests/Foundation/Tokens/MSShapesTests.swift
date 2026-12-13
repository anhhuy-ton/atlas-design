import Testing
@testable import MoonStyle

struct MSShapesTests {
    @Test func standardMatchesIOSCornerScale() {
        let shapes = MSShapes.standard

        #expect(shapes.none == 0)
        #expect(shapes.small == 6)
        #expect(shapes.medium == 10)
        #expect(shapes.large == 14)
        #expect(shapes.extraLarge == 22)
    }
}
