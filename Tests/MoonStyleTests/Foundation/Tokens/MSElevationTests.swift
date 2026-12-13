import Testing
@testable import MoonStyle

struct MSElevationTests {
    @Test func noneCastsNoShadow() {
        let none = MSElevation.standard.none

        #expect(none.opacity(for: .light) == 0)
        #expect(none.opacity(for: .dark) == 0)
    }

    @Test func floatingIsStrongerInDarkAppearance() {
        let floating = MSElevation.standard.floating

        #expect(floating.opacity(for: .light) == 0.12)
        #expect(floating.opacity(for: .dark) == 0.32)
        #expect(floating.y > 0)
    }

    @Test func hairlineIsOnePhysicalPixel() {
        #expect(MSStroke.standard.hairline(displayScale: 3) == 1.0 / 3)
    }
}
