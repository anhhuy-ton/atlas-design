import Testing
@testable import MoonStyle

@MainActor
struct MSButtonActionTests {
    @Test func defaultsToProminentWithoutRole() {
        let action = MSButtonAction("Retry") {}

        #expect(action.variant == .prominent)
        #expect(action.role == nil)
    }

    @Test func keepsDestructiveRole() {
        let action = MSButtonAction("Delete", role: .destructive) {}

        #expect(action.role == .destructive)
    }

    @Test func handlerRunsWhenInvoked() {
        var didRun = false
        let action = MSButtonAction("Retry") { didRun = true }

        action.handler()

        #expect(didRun)
    }
}
