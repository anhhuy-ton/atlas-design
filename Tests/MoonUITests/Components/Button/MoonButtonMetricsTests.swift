import SwiftUI
import Testing
@testable import MoonUI

struct MoonButtonMetricsTests {
    @Test func heightsFollowControlSize() {
        #expect(MoonButtonMetrics(controlSize: .small).height == 34)
        #expect(MoonButtonMetrics(controlSize: .regular).height == 44)
        #expect(MoonButtonMetrics(controlSize: .large).height == 50)
    }

    @Test func outerSizesMapToNearestSupported() {
        #expect(MoonButtonMetrics(controlSize: .mini) == MoonButtonMetrics(controlSize: .small))
        #expect(MoonButtonMetrics(controlSize: .extraLarge) == MoonButtonMetrics(controlSize: .large))
    }

    @Test func onlySmallIsCapsule() {
        #expect(MoonButtonMetrics(controlSize: .small).isCapsule)
        #expect(!MoonButtonMetrics(controlSize: .regular).isCapsule)
    }

    @Test func smallTextIsSubheadlineOthersHeadline() {
        #expect(MoonButtonMetrics(controlSize: .small).textStyle == .subheadline)
        #expect(MoonButtonMetrics(controlSize: .large).textStyle == .headline)
    }

    @Test func hitAreaGrowsToMinimumTouchTarget() {
        let small = MoonButtonMetrics(controlSize: .small)

        #expect(small.hitInset(forHeight: 34) == 5)
        #expect(small.hitInset(forHeight: 50) == 0)
    }
}
