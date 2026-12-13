import SwiftUI

public extension View {
    func msToast(_ toast: Binding<MSToast?>) -> some View {
        modifier(MSToastModifier(toast: toast))
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(spacing: 12) {
                MSToastView(toast: MSToast("Changes saved"), onAction: {})
                MSToastView(
                    toast: MSToast("Message archived", systemImage: "archivebox", action: MSButtonAction("Undo") {}),
                    onAction: {}
                )
                ForEach([MSToastVariant.success, .warning, .error], id: \.self) { variant in
                    MSToastView(toast: MSToast("Upload \(String(describing: variant))", message: "Details about what happened.", variant: variant), onAction: {})
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .msBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
