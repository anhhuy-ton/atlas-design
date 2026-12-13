import CoreGraphics
import Testing
@testable import MoonStyle

struct MSZoomScaleTests {
    @Test func clampsScaleToRange() {
        #expect(MSZoomScale.clamped(0.5) == 1)
        #expect(MSZoomScale.clamped(3) == 3)
        #expect(MSZoomScale.clamped(9) == 5)
    }

    @Test func doubleTapTogglesBetweenFitAndZoom() {
        #expect(MSZoomScale.toggled(from: 1) == 2.5)
        #expect(MSZoomScale.toggled(from: 3) == 1)
    }

    @Test func reportsZoomedOnlyAboveFit() {
        #expect(!MSZoomScale.isZoomed(1))
        #expect(MSZoomScale.isZoomed(1.5))
    }

    @Test func offsetStaysWithinZoomedImageEdges() {
        let size = CGSize(width: 100, height: 200)
        let offset = MSZoomScale.clampedOffset(CGSize(width: 500, height: -500), scale: 2, in: size)
        #expect(offset == CGSize(width: 50, height: -100))
    }

    @Test func offsetIsCenteredAtFit() {
        let offset = MSZoomScale.clampedOffset(CGSize(width: 30, height: 30), scale: 1, in: CGSize(width: 100, height: 100))
        #expect(offset == .zero)
    }
}
