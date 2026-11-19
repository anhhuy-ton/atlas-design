import Testing
@testable import MoonUI

struct MoonTypographyTests {
    @Test func standardMatchesMaterialTypeScale() {
        let typography = MoonTypography.standard

        #expect(typography.displayLarge.size == 57)
        #expect(typography.displayLarge.lineHeight == 64)
        #expect(typography.bodyLarge.size == 16)
        #expect(typography.bodyLarge.tracking == 0.5)
        #expect(typography.labelSmall.size == 11)
        #expect(typography.labelSmall.weight == .medium)
    }
}
