import Testing
@testable import MoonUI

struct MoonElevationTests {
    @Test func noneCastsNoShadow() {
        let none = MoonElevation.standard.none

        #expect(none.opacity(for: .light) == 0)
        #expect(none.opacity(for: .dark) == 0)
    }

    @Test func floatingIsStrongerInDarkAppearance() {
        let floating = MoonElevation.standard.floating

        #expect(floating.opacity(for: .light) == 0.12)
        #expect(floating.opacity(for: .dark) == 0.32)
        #expect(floating.y > 0)
    }

    @Test func hairlineIsOnePhysicalPixel() {
        #expect(MoonStroke.standard.hairline(displayScale: 3) == 1.0 / 3)
    }
}
