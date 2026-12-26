import Testing
@testable import AtlasDesign

@MainActor
struct ADDialogTests {
    @Test func isDismissibleWithoutSecondaryActionByDefault() {
        let dialog = ADDialog("Saved", primaryAction: ADButtonAction("OK") {})

        #expect(dialog.isDismissible)
        #expect(dialog.secondaryAction == nil)
        #expect(dialog.message == nil)
        #expect(dialog.systemImage == nil)
    }

    @Test func symbolFollowsPrimaryRole() {
        let neutral = ADDialog("Saved", primaryAction: ADButtonAction("OK") {})
        let destructive = ADDialog("Delete?", primaryAction: ADButtonAction("Delete", role: .destructive) {})

        #expect(neutral.symbolColor == \ADColors.tint)
        #expect(destructive.symbolColor == \ADColors.destructive)
    }

    @Test func eachDialogHasItsOwnIdentity() {
        let first = ADDialog("Saved", primaryAction: ADButtonAction("OK") {})
        let second = ADDialog("Saved", primaryAction: ADButtonAction("OK") {})

        #expect(first.id != second.id)
    }
}
