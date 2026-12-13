import CoreGraphics
import Testing
@testable import MoonUI

struct MoonZoomScaleTests {
    @Test func clampsScaleToRange() {
        #expect(MoonZoomScale.clamped(0.5) == 1)
        #expect(MoonZoomScale.clamped(3) == 3)
        #expect(MoonZoomScale.clamped(9) == 5)
    }

    @Test func doubleTapTogglesBetweenFitAndZoom() {
        #expect(MoonZoomScale.toggled(from: 1) == 2.5)
        #expect(MoonZoomScale.toggled(from: 3) == 1)
    }

    @Test func reportsZoomedOnlyAboveFit() {
        #expect(!MoonZoomScale.isZoomed(1))
        #expect(MoonZoomScale.isZoomed(1.5))
    }

    @Test func offsetStaysWithinZoomedImageEdges() {
        let size = CGSize(width: 100, height: 200)
        let offset = MoonZoomScale.clampedOffset(CGSize(width: 500, height: -500), scale: 2, in: size)
        #expect(offset == CGSize(width: 50, height: -100))
    }

    @Test func offsetIsCenteredAtFit() {
        let offset = MoonZoomScale.clampedOffset(CGSize(width: 30, height: 30), scale: 1, in: CGSize(width: 100, height: 100))
        #expect(offset == .zero)
    }
}
