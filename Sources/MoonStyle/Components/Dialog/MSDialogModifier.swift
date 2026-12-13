import SwiftUI

struct MSDialogModifier: ViewModifier {
    @Binding var dialog: MSDialog?
    @State private var presented: MSDialog?

    func body(content: Content) -> some View {
        content
            .onChange(of: dialog?.id, initial: true) {
                present(dialog)
            }
            .fullScreenCover(item: $presented) { shown in
                MSDialogView(dialog: shown) { dialog = nil }
                    .presentationBackground(.clear)
            }
    }

    private func present(_ next: MSDialog?) {
        var transaction = Transaction()
        transaction.disablesAnimations = true
        withTransaction(transaction) {
            presented = next
        }
    }
}
