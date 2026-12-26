import CoreGraphics
import Testing
@testable import AtlasDesign

struct ADZoomScaleTests {
    @Test func clampsScaleToRange() {
        #expect(ADZoomScale.clamped(0.5) == 1)
        #expect(ADZoomScale.clamped(3) == 3)
        #expect(ADZoomScale.clamped(9) == 5)
    }

    @Test func doubleTapTogglesBetweenFitAndZoom() {
        #expect(ADZoomScale.toggled(from: 1) == 2.5)
        #expect(ADZoomScale.toggled(from: 3) == 1)
    }

    @Test func reportsZoomedOnlyAboveFit() {
        #expect(!ADZoomScale.isZoomed(1))
        #expect(ADZoomScale.isZoomed(1.5))
    }

    @Test func offsetStaysWithinZoomedImageEdges() {
        let size = CGSize(width: 100, height: 200)
        let offset = ADZoomScale.clampedOffset(CGSize(width: 500, height: -500), scale: 2, in: size)
        #expect(offset == CGSize(width: 50, height: -100))
    }

    @Test func offsetIsCenteredAtFit() {
        let offset = ADZoomScale.clampedOffset(CGSize(width: 30, height: 30), scale: 1, in: CGSize(width: 100, height: 100))
        #expect(offset == .zero)
    }
}
