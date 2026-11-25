import SwiftUI

public struct MoonButton: View {
    @Environment(\.moonTheme) private var theme
    private let title: LocalizedStringKey?
    private let systemImage: String?
    private let accessibilityLabel: LocalizedStringKey?
    private let variant: MoonButtonVariant
    private let size: MoonButtonSize
    private let action: () -> Void

    public init(
        _ title: LocalizedStringKey,
        systemImage: String? = nil,
        variant: MoonButtonVariant = .filled,
        size: MoonButtonSize = .medium,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.systemImage = systemImage
        self.accessibilityLabel = nil
        self.variant = variant
        self.size = size
        self.action = action
    }

    public init(
        systemImage: String,
        accessibilityLabel: LocalizedStringKey,
        variant: MoonButtonVariant = .filled,
        size: MoonButtonSize = .medium,
        action: @escaping () -> Void
    ) {
        self.title = nil
        self.systemImage = systemImage
        self.accessibilityLabel = accessibilityLabel
        self.variant = variant
        self.size = size
        self.action = action
    }

    public init(_ action: MoonButtonAction, size: MoonButtonSize = .medium) {
        self.init(action.title, variant: action.variant, size: size, action: action.handler)
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: theme.spacing.small) {
                if let systemImage {
                    MoonIcon(systemName: systemImage, size: .small, color: nil, accessibilityLabel: accessibilityLabel)
                }
                if let title {
                    Text(title)
                }
            }
        }
        .buttonStyle(MoonButtonStyle(variant: variant, size: size, isIconOnly: title == nil))
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(alignment: .leading, spacing: 12) {
                ForEach(MoonButtonVariant.allCases, id: \.self) { variant in
                    MoonButton(LocalizedStringKey("\(variant)".capitalized), variant: variant) {}
                }
                HStack {
                    ForEach(MoonButtonSize.allCases, id: \.self) { size in
                        MoonButton(LocalizedStringKey("\(size)".capitalized), variant: .outlined, size: size) {}
                    }
                }
                HStack {
                    MoonButton("Add", systemImage: "plus") {}
                    MoonButton(systemImage: "gearshape", accessibilityLabel: "Settings", variant: .outlined) {}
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
