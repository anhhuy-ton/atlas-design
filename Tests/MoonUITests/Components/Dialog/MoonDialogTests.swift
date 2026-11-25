import Testing
@testable import MoonUI

@MainActor
struct MoonDialogTests {
    @Test func isDismissibleWithoutSecondaryActionByDefault() {
        let dialog = MoonDialog("Saved", primaryAction: MoonButtonAction("OK") {})

        #expect(dialog.isDismissible)
        #expect(dialog.secondaryAction == nil)
        #expect(dialog.message == nil)
        #expect(dialog.systemImage == nil)
    }

    @Test func symbolFollowsPrimaryRole() {
        let neutral = MoonDialog("Saved", primaryAction: MoonButtonAction("OK") {})
        let destructive = MoonDialog("Delete?", primaryAction: MoonButtonAction("Delete", role: .destructive) {})

        #expect(neutral.symbolColor == \MoonColors.tint)
        #expect(destructive.symbolColor == \MoonColors.destructive)
    }

    @Test func eachDialogHasItsOwnIdentity() {
        let first = MoonDialog("Saved", primaryAction: MoonButtonAction("OK") {})
        let second = MoonDialog("Saved", primaryAction: MoonButtonAction("OK") {})

        #expect(first.id != second.id)
    }
}
