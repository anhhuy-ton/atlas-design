import Testing
@testable import MoonStyle

struct MSPresentationTests {
    @Test func sheetExposesOnlySheetRoute() {
        let presentation = MSPresentation<TestRoute>.sheet(.settings)
        #expect(presentation.sheetRoute == .settings)
        #expect(presentation.coverRoute == nil)
    }

    @Test func coverExposesOnlyCoverRoute() {
        let presentation = MSPresentation<TestRoute>.fullScreenCover(.profile)
        #expect(presentation.coverRoute == .profile)
        #expect(presentation.sheetRoute == nil)
    }

    @Test func identityDistinguishesStyleAndRoute() {
        #expect(MSPresentation<TestRoute>.sheet(.settings).id != MSPresentation<TestRoute>.fullScreenCover(.settings).id)
        #expect(MSPresentation<TestRoute>.sheet(.settings).id == MSPresentation<TestRoute>.sheet(.settings).id)
    }
}
