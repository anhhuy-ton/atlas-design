import Testing
@testable import MoonUI

@MainActor
struct MoonButtonActionTests {
    @Test func defaultsToProminentWithoutRole() {
        let action = MoonButtonAction("Retry") {}

        #expect(action.variant == .prominent)
        #expect(action.role == nil)
    }

    @Test func keepsDestructiveRole() {
        let action = MoonButtonAction("Delete", role: .destructive) {}

        #expect(action.role == .destructive)
    }

    @Test func handlerRunsWhenInvoked() {
        var didRun = false
        let action = MoonButtonAction("Retry") { didRun = true }

        action.handler()

        #expect(didRun)
    }
}
