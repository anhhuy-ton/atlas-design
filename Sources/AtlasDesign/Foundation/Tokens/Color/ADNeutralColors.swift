import SwiftUI
import UIKit

public struct ADNeutralColors: Sendable, Equatable {
    public let label: Color
    public let secondaryLabel: Color
    public let tertiaryLabel: Color
    public let quaternaryLabel: Color
    public let background: Color
    public let secondaryBackground: Color
    public let tertiaryBackground: Color
    public let groupedBackground: Color
    public let secondaryGroupedBackground: Color
    public let tertiaryGroupedBackground: Color
    public let separator: Color
    public let opaqueSeparator: Color

    public init(
        label: Color,
        secondaryLabel: Color,
        tertiaryLabel: Color,
        quaternaryLabel: Color,
        background: Color,
        secondaryBackground: Color,
        tertiaryBackground: Color,
        groupedBackground: Color,
        secondaryGroupedBackground: Color,
        tertiaryGroupedBackground: Color,
        separator: Color,
        opaqueSeparator: Color
    ) {
        self.label = label
        self.secondaryLabel = secondaryLabel
        self.tertiaryLabel = tertiaryLabel
        self.quaternaryLabel = quaternaryLabel
        self.background = background
        self.secondaryBackground = secondaryBackground
        self.tertiaryBackground = tertiaryBackground
        self.groupedBackground = groupedBackground
        self.secondaryGroupedBackground = secondaryGroupedBackground
        self.tertiaryGroupedBackground = tertiaryGroupedBackground
        self.separator = separator
        self.opaqueSeparator = opaqueSeparator
    }
}

public extension ADNeutralColors {
    static let system = ADNeutralColors(
        label: Color(uiColor: .label),
        secondaryLabel: Color(uiColor: .secondaryLabel),
        tertiaryLabel: Color(uiColor: .tertiaryLabel),
        quaternaryLabel: Color(uiColor: .quaternaryLabel),
        background: Color(uiColor: .systemBackground),
        secondaryBackground: Color(uiColor: .secondarySystemBackground),
        tertiaryBackground: Color(uiColor: .tertiarySystemBackground),
        groupedBackground: Color(uiColor: .systemGroupedBackground),
        secondaryGroupedBackground: Color(uiColor: .secondarySystemGroupedBackground),
        tertiaryGroupedBackground: Color(uiColor: .tertiarySystemGroupedBackground),
        separator: Color(uiColor: .separator),
        opaqueSeparator: Color(uiColor: .opaqueSeparator)
    )
}
