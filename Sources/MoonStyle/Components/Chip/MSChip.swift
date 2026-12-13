import SwiftUI

public struct MSChip: View {
    private static let baseHeight: CGFloat = 32

    @Environment(\.msTheme) private var theme
    @Environment(\.msColors) private var colors
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @ScaledMetric(relativeTo: .subheadline) private var height = MSChip.baseHeight
    private let title: LocalizedStringKey
    private let systemImage: String?
    private let isSelected: Bool
    private let action: () -> Void

    public init(_ title: LocalizedStringKey, systemImage: String? = nil, isSelected: Bool = false, action: @escaping () -> Void) {
        self.title = title
        self.systemImage = systemImage
        self.isSelected = isSelected
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: theme.spacing.extraSmall) {
                if let symbol {
                    MSIcon(systemName: symbol, scale: .small, color: nil)
                        .transition(.scale.combined(with: .opacity))
                }
                Text(title)
                    .msTextStyle(.subheadline, weight: .medium)
            }
            .foregroundStyle(isSelected ? colors.tint : colors.label)
            .padding(.horizontal, theme.spacing.small + theme.spacing.extraSmall)
            .frame(minHeight: height)
            .background(Capsule().fill(isSelected ? colors.tintFill : colors.secondaryFill))
            .padding(.vertical, hitInset)
            .contentShape(Rectangle())
            .padding(.vertical, -hitInset)
        }
        .buttonStyle(.msPressable)
        .animation(theme.motion.animation(\.playful, reduceMotion: reduceMotion), value: isSelected)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var symbol: String? {
        isSelected ? "checkmark" : systemImage
    }

    private var hitInset: CGFloat {
        max(0, (MSButtonMetrics.minimumHitHeight - height) / 2)
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            MSFlowLayout {
                MSChip("All", isSelected: true) {}
                MSChip("Work", systemImage: "briefcase") {}
                MSChip("Personal") {}
            }
            .padding()
            .msBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
