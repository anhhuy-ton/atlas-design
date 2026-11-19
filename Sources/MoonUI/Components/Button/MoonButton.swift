import SwiftUI

public struct MoonButton: View {
    @Environment(\.moonTheme) private var theme
    private let title: LocalizedStringKey
    private let systemImage: String?
    private let variant: MoonButtonVariant
    private let action: () -> Void

    public init(
        _ title: LocalizedStringKey,
        systemImage: String? = nil,
        variant: MoonButtonVariant = .filled,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.systemImage = systemImage
        self.variant = variant
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: theme.spacing.small) {
                if let systemImage {
                    MoonIcon(systemName: systemImage, size: .small, color: nil)
                }
                Text(title)
            }
        }
        .buttonStyle(.moon(variant))
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(spacing: 12) {
                ForEach(MoonButtonVariant.allCases, id: \.self) { variant in
                    MoonButton(LocalizedStringKey("\(variant)".capitalized), variant: variant) {}
                }
                MoonButton("Add", systemImage: "plus") {}
                MoonButton("Disabled") {}
                    .disabled(true)
                MoonButton("Disabled", variant: .outlined) {}
                    .disabled(true)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .moonBackground(\.surface)
            .environment(\.colorScheme, appearance)
        }
    }
}
