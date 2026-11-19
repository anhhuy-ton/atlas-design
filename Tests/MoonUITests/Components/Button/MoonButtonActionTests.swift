import Testing
@testable import MoonUI

@MainActor
struct MoonButtonActionTests {
    @Test func defaultsToFilledVariant() {
        let action = MoonButtonAction("Retry") {}

        #expect(action.variant == .filled)
    }

    @Test func handlerRunsWhenInvoked() {
        var didRun = false
        let action = MoonButtonAction("Retry") { didRun = true }

        action.handler()

        #expect(didRun)
    }
}
