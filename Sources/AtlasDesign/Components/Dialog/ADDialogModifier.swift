import SwiftUI

struct ADDialogModifier: ViewModifier {
    @Binding var dialog: ADDialog?
    @State private var presented: ADDialog?

    func body(content: Content) -> some View {
        content
            .onChange(of: dialog?.id, initial: true) {
                present(dialog)
            }
            .fullScreenCover(item: $presented) { shown in
                ADDialogView(dialog: shown) { dialog = nil }
                    .presentationBackground(.clear)
            }
    }

    private func present(_ next: ADDialog?) {
        var transaction = Transaction()
        transaction.disablesAnimations = true
        withTransaction(transaction) {
            presented = next
        }
    }
}
