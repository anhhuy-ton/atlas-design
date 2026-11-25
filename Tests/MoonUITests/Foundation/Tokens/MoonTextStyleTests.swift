import SwiftUI
import Testing
@testable import MoonUI

struct MoonTextStyleTests {
    @Test func mapsToAppleTextStyles() {
        #expect(MoonTextStyle.largeTitle.textStyle == .largeTitle)
        #expect(MoonTextStyle.title1.textStyle == .title)
        #expect(MoonTextStyle.body.textStyle == .body)
        #expect(MoonTextStyle.caption1.textStyle == .caption)
        #expect(MoonTextStyle.caption2.textStyle == .caption2)
    }

    @Test func onlyDisplayStylesAreRounded() {
        let rounded = MoonTextStyle.allCases.filter { $0.design == .rounded }

        #expect(rounded == [.largeTitle, .title1, .title2, .title3])
    }

    @Test func defaultWeightsFollowTheScale() {
        #expect(MoonTextStyle.largeTitle.defaultWeight == .bold)
        #expect(MoonTextStyle.title3.defaultWeight == .semibold)
        #expect(MoonTextStyle.headline.defaultWeight == .semibold)
        #expect(MoonTextStyle.body.defaultWeight == .regular)
    }

    @Test func explicitWeightOverridesDefault() {
        #expect(MoonTextStyle.body.font(weight: .semibold) == .system(.body, design: .default, weight: .semibold))
        #expect(MoonTextStyle.body.font() == .system(.body, design: .default, weight: .regular))
    }
}
