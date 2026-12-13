import SwiftUI

public struct MSChoiceRow: View {
    private static let baseKeySize: CGFloat = 28

    @Environment(\.msTheme) private var theme
    @Environment(\.msColors) private var colors
    @Environment(\.displayScale) private var displayScale
    @ScaledMetric(relativeTo: .body) private var keySize = MSChoiceRow.baseKeySize
    private let key: String
    private let text: String
    private let state: MSChoiceState
    private let stateLabel: Text?
    private let action: () -> Void

    public init(
        key: String,
        text: String,
        state: MSChoiceState = .idle,
        stateLabel: Text? = nil,
        action: @escaping () -> Void
    ) {
        self.key = key
        self.text = text
        self.state = state
        self.stateLabel = stateLabel
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: theme.spacing.medium) {
                Text(verbatim: key)
                    .msTextStyle(.subheadline, weight: .semibold)
                    .foregroundStyle(state.keyForegroundColor(in: colors))
                    .frame(width: keySize, height: keySize)
                    .background(Circle().fill(state.keyBackgroundColor(in: colors)))
                    .accessibilityHidden(true)
                Text(verbatim: text)
                    .msTextStyle(.body)
                    .foregroundStyle(state.textColor(in: colors))
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                if let symbol = state.symbol {
                    MSIcon(systemName: symbol.name, scale: .large, color: symbol.color)
                }
            }
            .padding(theme.spacing.medium)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(shape.fill(state.backgroundColor(in: colors)))
            .overlay {
                shape.strokeBorder(
                    state.borderColor(in: colors),
                    lineWidth: state.usesThickBorder ? theme.stroke.thick : theme.stroke.hairline(displayScale: displayScale)
                )
            }
            .contentShape(shape)
        }
        .buttonStyle(.msPressable)
        .accessibilityLabel(Text(verbatim: "\(key). \(text)"))
        .accessibilityValue(stateLabel ?? Text(verbatim: ""))
        .accessibilityAddTraits(state == .selected ? .isSelected : [])
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: theme.shapes.medium, style: .continuous)
    }
}

#Preview {
    VStack(spacing: MSSpacing.standard.small) {
        ForEach(Array(MSChoiceState.allCases.enumerated()), id: \.offset) { index, state in
            MSChoiceRow(key: ["A", "B", "C", "D", "E"][index], text: "\(state)".capitalized, state: state) {}
        }
    }
    .padding(MSSpacing.standard.medium)
    .msBackground(\.groupedBackground)
}
