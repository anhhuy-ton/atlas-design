import SwiftUI
import Testing
@testable import MoonStyle

struct MSTextStyleTests {
    @Test func mapsToAppleTextStyles() {
        #expect(MSTextStyle.largeTitle.textStyle == .largeTitle)
        #expect(MSTextStyle.title1.textStyle == .title)
        #expect(MSTextStyle.body.textStyle == .body)
        #expect(MSTextStyle.caption1.textStyle == .caption)
        #expect(MSTextStyle.caption2.textStyle == .caption2)
    }

    @Test func onlyDisplayStylesAreRounded() {
        let rounded = MSTextStyle.allCases.filter { $0.design == .rounded }

        #expect(rounded == [.largeTitle, .title1, .title2, .title3])
    }

    @Test func defaultWeightsFollowTheScale() {
        #expect(MSTextStyle.largeTitle.defaultWeight == .bold)
        #expect(MSTextStyle.title3.defaultWeight == .semibold)
        #expect(MSTextStyle.headline.defaultWeight == .semibold)
        #expect(MSTextStyle.body.defaultWeight == .regular)
    }

    @Test func explicitWeightOverridesDefault() {
        #expect(MSTextStyle.body.font(weight: .semibold) == .system(.body, design: .default, weight: .semibold))
        #expect(MSTextStyle.body.font() == .system(.body, design: .default, weight: .regular))
    }
}
