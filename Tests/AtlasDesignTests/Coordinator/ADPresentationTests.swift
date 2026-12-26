import Testing
@testable import AtlasDesign

struct ADPresentationTests {
    @Test func sheetExposesOnlySheetRoute() {
        let presentation = ADPresentation<TestRoute>.sheet(.settings)
        #expect(presentation.sheetRoute == .settings)
        #expect(presentation.coverRoute == nil)
    }

    @Test func coverExposesOnlyCoverRoute() {
        let presentation = ADPresentation<TestRoute>.fullScreenCover(.profile)
        #expect(presentation.coverRoute == .profile)
        #expect(presentation.sheetRoute == nil)
    }

    @Test func identityDistinguishesStyleAndRoute() {
        #expect(ADPresentation<TestRoute>.sheet(.settings).id != ADPresentation<TestRoute>.fullScreenCover(.settings).id)
        #expect(ADPresentation<TestRoute>.sheet(.settings).id == ADPresentation<TestRoute>.sheet(.settings).id)
    }
}
