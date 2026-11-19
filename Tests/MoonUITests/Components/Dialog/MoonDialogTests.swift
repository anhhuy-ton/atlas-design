import Testing
@testable import MoonUI

@MainActor
struct MoonDialogTests {
    @Test func isDismissibleWithoutSecondaryActionByDefault() {
        let dialog = MoonDialog("Saved", primaryAction: MoonButtonAction("OK") {})

        #expect(dialog.isDismissible)
        #expect(dialog.secondaryAction == nil)
        #expect(dialog.message == nil)
    }

    @Test func eachDialogHasItsOwnIdentity() {
        let first = MoonDialog("Saved", primaryAction: MoonButtonAction("OK") {})
        let second = MoonDialog("Saved", primaryAction: MoonButtonAction("OK") {})

        #expect(first.id != second.id)
    }
}
