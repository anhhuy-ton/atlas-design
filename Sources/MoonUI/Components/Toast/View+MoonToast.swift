import SwiftUI

public extension View {
    func moonToast(_ toast: Binding<MoonToast?>) -> some View {
        modifier(MoonToastModifier(toast: toast))
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(spacing: 12) {
                MoonToastView(toast: MoonToast("Changes saved"), onAction: {})
                MoonToastView(
                    toast: MoonToast("Message archived", systemImage: "archivebox", action: MoonButtonAction("Undo") {}),
                    onAction: {}
                )
                ForEach([MoonToastVariant.success, .warning, .error], id: \.self) { variant in
                    MoonToastView(toast: MoonToast("Upload \(String(describing: variant))", message: "Details about what happened.", variant: variant), onAction: {})
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .moonBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
