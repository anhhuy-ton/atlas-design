import Testing
@testable import MoonStyle

@MainActor
struct MSDialogTests {
    @Test func isDismissibleWithoutSecondaryActionByDefault() {
        let dialog = MSDialog("Saved", primaryAction: MSButtonAction("OK") {})

        #expect(dialog.isDismissible)
        #expect(dialog.secondaryAction == nil)
        #expect(dialog.message == nil)
        #expect(dialog.systemImage == nil)
    }

    @Test func symbolFollowsPrimaryRole() {
        let neutral = MSDialog("Saved", primaryAction: MSButtonAction("OK") {})
        let destructive = MSDialog("Delete?", primaryAction: MSButtonAction("Delete", role: .destructive) {})

        #expect(neutral.symbolColor == \MSColors.tint)
        #expect(destructive.symbolColor == \MSColors.destructive)
    }

    @Test func eachDialogHasItsOwnIdentity() {
        let first = MSDialog("Saved", primaryAction: MSButtonAction("OK") {})
        let second = MSDialog("Saved", primaryAction: MSButtonAction("OK") {})

        #expect(first.id != second.id)
    }
}
