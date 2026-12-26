import Testing
@testable import AtlasDesign

@MainActor
struct ADButtonActionTests {
    @Test func defaultsToProminentWithoutRole() {
        let action = ADButtonAction("Retry") {}

        #expect(action.variant == .prominent)
        #expect(action.role == nil)
    }

    @Test func keepsDestructiveRole() {
        let action = ADButtonAction("Delete", role: .destructive) {}

        #expect(action.role == .destructive)
    }

    @Test func handlerRunsWhenInvoked() {
        var didRun = false
        let action = ADButtonAction("Retry") { didRun = true }

        action.handler()

        #expect(didRun)
    }
}
