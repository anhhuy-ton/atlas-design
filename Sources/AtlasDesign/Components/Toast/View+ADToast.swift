import SwiftUI

public extension View {
    func adToast(_ toast: Binding<ADToast?>) -> some View {
        modifier(ADToastModifier(toast: toast))
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(spacing: 12) {
                ADToastView(toast: ADToast("Changes saved"), onAction: {})
                ADToastView(
                    toast: ADToast("Message archived", systemImage: "archivebox", action: ADButtonAction("Undo") {}),
                    onAction: {}
                )
                ForEach([ADToastVariant.success, .warning, .error], id: \.self) { variant in
                    ADToastView(toast: ADToast("Upload \(String(describing: variant))", message: "Details about what happened.", variant: variant), onAction: {})
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .adBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
