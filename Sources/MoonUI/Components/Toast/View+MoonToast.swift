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
                MoonToastView(
                    toast: MoonToast("Event created", message: "Sunday, December 3 at 9:00 AM", systemImage: "checkmark.circle", action: MoonButtonAction("Undo", variant: .outlined) {}),
                    onAction: {}
                )
                MoonToastView(toast: MoonToast("Upload failed", systemImage: "exclamationmark.triangle", variant: .error), onAction: {})
            }
            .padding()
            .frame(maxWidth: .infinity)
            .moonBackground(\.secondaryGroupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
