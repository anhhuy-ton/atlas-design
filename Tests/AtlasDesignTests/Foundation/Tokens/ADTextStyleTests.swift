import SwiftUI
import Testing
@testable import AtlasDesign

struct ADTextStyleTests {
    @Test func mapsToAppleTextStyles() {
        #expect(ADTextStyle.largeTitle.textStyle == .largeTitle)
        #expect(ADTextStyle.title1.textStyle == .title)
        #expect(ADTextStyle.body.textStyle == .body)
        #expect(ADTextStyle.caption1.textStyle == .caption)
        #expect(ADTextStyle.caption2.textStyle == .caption2)
    }

    @Test func onlyDisplayStylesAreRounded() {
        let rounded = ADTextStyle.allCases.filter { $0.design == .rounded }

        #expect(rounded == [.largeTitle, .title1, .title2, .title3])
    }

    @Test func defaultWeightsFollowTheScale() {
        #expect(ADTextStyle.largeTitle.defaultWeight == .bold)
        #expect(ADTextStyle.title3.defaultWeight == .semibold)
        #expect(ADTextStyle.headline.defaultWeight == .semibold)
        #expect(ADTextStyle.body.defaultWeight == .regular)
    }

    @Test func explicitWeightOverridesDefault() {
        #expect(ADTextStyle.body.font(weight: .semibold) == .system(.body, design: .default, weight: .semibold))
        #expect(ADTextStyle.body.font() == .system(.body, design: .default, weight: .regular))
    }
}
