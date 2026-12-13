import SwiftUI

public extension View {
    func msDialog(_ dialog: Binding<MSDialog?>) -> some View {
        modifier(MSDialogModifier(dialog: dialog))
    }
}
