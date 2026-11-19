import Testing
@testable import MoonUI

struct MoonShapesTests {
    @Test func standardMatchesMaterialCornerScale() {
        let shapes = MoonShapes.standard

        #expect(shapes.none == 0)
        #expect(shapes.extraSmall == 4)
        #expect(shapes.small == 8)
        #expect(shapes.medium == 12)
        #expect(shapes.large == 16)
        #expect(shapes.extraLarge == 28)
    }
}
