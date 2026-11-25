import SwiftUI

public struct MoonButton: View {
    @Environment(\.moonTheme) private var theme
    private let title: LocalizedStringKey?
    private let systemImage: String?
    private let accessibilityLabel: LocalizedStringKey?
    private let variant: MoonButtonVariant
    private let role: ButtonRole?
    private let isLoading: Bool
    private let isFullWidth: Bool
    private let action: () -> Void

    public init(
        _ title: LocalizedStringKey,
        systemImage: String? = nil,
        variant: MoonButtonVariant = .prominent,
        role: ButtonRole? = nil,
        isLoading: Bool = false,
        isFullWidth: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.systemImage = systemImage
        self.accessibilityLabel = nil
        self.variant = variant
        self.role = role
        self.isLoading = isLoading
        self.isFullWidth = isFullWidth
        self.action = action
    }

    public init(
        systemImage: String,
        accessibilityLabel: LocalizedStringKey,
        variant: MoonButtonVariant = .prominent,
        role: ButtonRole? = nil,
        isLoading: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = nil
        self.systemImage = systemImage
        self.accessibilityLabel = accessibilityLabel
        self.variant = variant
        self.role = role
        self.isLoading = isLoading
        self.isFullWidth = false
        self.action = action
    }

    public init(_ action: MoonButtonAction, isLoading: Bool = false, isFullWidth: Bool = false) {
        self.init(action.title, variant: action.variant, role: action.role, isLoading: isLoading, isFullWidth: isFullWidth, action: action.handler)
    }

    public var body: some View {
        Button(role: role, action: action) {
            HStack(spacing: theme.spacing.small) {
                leading
                if let title {
                    Text(title)
                }
            }
        }
        .buttonStyle(MoonButtonStyle(variant: variant, isIconOnly: title == nil, isFullWidth: isFullWidth))
        .allowsHitTesting(!isLoading)
        .accessibilityValue(isLoading ? Text("Loading") : Text(verbatim: ""))
    }

    @ViewBuilder
    private var leading: some View {
        if isLoading {
            ProgressView()
                .controlSize(.small)
        } else if let systemImage {
            MoonIcon(systemName: systemImage, size: .small, color: nil, accessibilityLabel: accessibilityLabel)
        }
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(alignment: .leading, spacing: 12) {
                ForEach(MoonButtonVariant.allCases, id: \.self) { variant in
                    HStack {
                        MoonButton(LocalizedStringKey("\(variant)".capitalized), variant: variant) {}
                        MoonButton("Delete", variant: variant, role: .destructive) {}
                    }
                }
                HStack {
                    MoonButton("Small", variant: .bordered) {}
                        .controlSize(.small)
                    MoonButton("Regular", variant: .bordered) {}
                    MoonButton("Large", variant: .bordered) {}
                        .controlSize(.large)
                }
                HStack {
                    MoonButton("Add", systemImage: "plus") {}
                    MoonButton(systemImage: "gearshape", accessibilityLabel: "Settings", variant: .bordered) {}
                    MoonButton("Saving", isLoading: true) {}
                    MoonButton("Disabled") {}
                        .disabled(true)
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .moonBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
