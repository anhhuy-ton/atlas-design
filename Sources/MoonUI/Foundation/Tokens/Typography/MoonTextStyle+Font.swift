import SwiftUI

public extension MoonTextStyle {
    func font(weight: Font.Weight? = nil) -> Font {
        .system(textStyle, design: design, weight: weight ?? defaultWeight)
    }
}

extension MoonTextStyle {
    var textStyle: Font.TextStyle {
        switch self {
        case .largeTitle: .largeTitle
        case .title1: .title
        case .title2: .title2
        case .title3: .title3
        case .headline: .headline
        case .body: .body
        case .callout: .callout
        case .subheadline: .subheadline
        case .footnote: .footnote
        case .caption1: .caption
        case .caption2: .caption2
        }
    }

    var design: Font.Design {
        isDisplay ? .rounded : .default
    }

    var defaultWeight: Font.Weight {
        switch self {
        case .largeTitle, .title1, .title2: .bold
        case .title3, .headline: .semibold
        case .body, .callout, .subheadline, .footnote, .caption1, .caption2: .regular
        }
    }

    private var isDisplay: Bool {
        switch self {
        case .largeTitle, .title1, .title2, .title3: true
        case .headline, .body, .callout, .subheadline, .footnote, .caption1, .caption2: false
        }
    }
}
