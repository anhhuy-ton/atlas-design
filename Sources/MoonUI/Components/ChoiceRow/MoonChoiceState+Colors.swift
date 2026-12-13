import SwiftUI

extension MoonChoiceState {
    func backgroundColor(in colors: MoonColors) -> Color {
        switch self {
        case .idle, .dimmed: colors.secondaryGroupedBackground
        case .selected: colors.tintFill
        case .correct: colors.successFill
        case .incorrect: colors.destructiveFill
        }
    }

    func borderColor(in colors: MoonColors) -> Color {
        switch self {
        case .idle, .dimmed: colors.separator
        case .selected: colors.tint
        case .correct: colors.success
        case .incorrect: colors.destructive
        }
    }

    func keyBackgroundColor(in colors: MoonColors) -> Color {
        switch self {
        case .idle, .dimmed: colors.tertiaryFill
        case .selected: colors.tint
        case .correct: colors.success
        case .incorrect: colors.destructive
        }
    }

    func keyForegroundColor(in colors: MoonColors) -> Color {
        switch self {
        case .idle, .dimmed: colors.secondaryLabel
        case .selected: colors.onTint
        case .correct, .incorrect: colors.onStatus
        }
    }

    func textColor(in colors: MoonColors) -> Color {
        self == .dimmed ? colors.secondaryLabel : colors.label
    }

    var symbol: (name: String, color: KeyPath<MoonColors, Color>)? {
        switch self {
        case .correct: ("checkmark.circle.fill", \.success)
        case .incorrect: ("xmark.circle.fill", \.destructive)
        case .idle, .selected, .dimmed: nil
        }
    }

    var usesThickBorder: Bool {
        switch self {
        case .selected, .correct, .incorrect: true
        case .idle, .dimmed: false
        }
    }
}
