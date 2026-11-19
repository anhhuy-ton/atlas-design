import Testing
@testable import MoonUI

@MainActor
struct MoonEmptyStateActionTests {
    @Test func defaultsToFilledVariant() {
        let action = MoonEmptyStateAction("Retry") {}

        #expect(action.variant == .filled)
    }

    @Test func handlerRunsWhenInvoked() {
        var didRun = false
        let action = MoonEmptyStateAction("Retry") { didRun = true }

        action.handler()

        #expect(didRun)
    }
}
