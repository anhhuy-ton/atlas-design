import SwiftUI
import Testing
@testable import AtlasDesign

struct ADButtonMetricsTests {
    @Test func heightsFollowControlSize() {
        #expect(ADButtonMetrics(controlSize: .small).height == 34)
        #expect(ADButtonMetrics(controlSize: .regular).height == 44)
        #expect(ADButtonMetrics(controlSize: .large).height == 50)
    }

    @Test func outerSizesMapToNearestSupported() {
        #expect(ADButtonMetrics(controlSize: .mini) == ADButtonMetrics(controlSize: .small))
        #expect(ADButtonMetrics(controlSize: .extraLarge) == ADButtonMetrics(controlSize: .large))
    }

    @Test func onlySmallIsCapsule() {
        #expect(ADButtonMetrics(controlSize: .small).isCapsule)
        #expect(!ADButtonMetrics(controlSize: .regular).isCapsule)
    }

    @Test func smallTextIsSubheadlineOthersHeadline() {
        #expect(ADButtonMetrics(controlSize: .small).textStyle == .subheadline)
        #expect(ADButtonMetrics(controlSize: .large).textStyle == .headline)
    }

    @Test func hitAreaGrowsToMinimumTouchTarget() {
        let small = ADButtonMetrics(controlSize: .small)

        #expect(small.hitInset(forHeight: 34) == 5)
        #expect(small.hitInset(forHeight: 50) == 0)
    }
}
