import SwiftUI
import Testing
@testable import MoonStyle

struct MSButtonMetricsTests {
    @Test func heightsFollowControlSize() {
        #expect(MSButtonMetrics(controlSize: .small).height == 34)
        #expect(MSButtonMetrics(controlSize: .regular).height == 44)
        #expect(MSButtonMetrics(controlSize: .large).height == 50)
    }

    @Test func outerSizesMapToNearestSupported() {
        #expect(MSButtonMetrics(controlSize: .mini) == MSButtonMetrics(controlSize: .small))
        #expect(MSButtonMetrics(controlSize: .extraLarge) == MSButtonMetrics(controlSize: .large))
    }

    @Test func onlySmallIsCapsule() {
        #expect(MSButtonMetrics(controlSize: .small).isCapsule)
        #expect(!MSButtonMetrics(controlSize: .regular).isCapsule)
    }

    @Test func smallTextIsSubheadlineOthersHeadline() {
        #expect(MSButtonMetrics(controlSize: .small).textStyle == .subheadline)
        #expect(MSButtonMetrics(controlSize: .large).textStyle == .headline)
    }

    @Test func hitAreaGrowsToMinimumTouchTarget() {
        let small = MSButtonMetrics(controlSize: .small)

        #expect(small.hitInset(forHeight: 34) == 5)
        #expect(small.hitInset(forHeight: 50) == 0)
    }
}
