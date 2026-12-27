import SwiftUI
import UIKit

public struct ADColors: Sendable, Equatable {
    private static let lightFillOpacity = 0.15
    private static let darkFillOpacity = 0.22
    private static let lightScrimOpacity = 0.4
    private static let darkScrimOpacity = 0.6

    public let tint: Color
    public let onTint: Color
    public let tintFill: Color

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

    public let fill = Color(uiColor: .systemFill)
    public let secondaryFill = Color(uiColor: .secondarySystemFill)
    public let tertiaryFill = Color(uiColor: .tertiarySystemFill)
    public let quaternaryFill = Color(uiColor: .quaternarySystemFill)

    public let separator: Color
    public let opaqueSeparator: Color

    public let success: Color
    public let warning: Color
    public let destructive: Color
    public let info: Color
    public let onStatus = Color.white

    public let successFill: Color
    public let warningFill: Color
    public let destructiveFill: Color
    public let infoFill: Color

    public let scrim: Color
    private let fillOpacity: Double

    init(theme: ADTheme, appearance: ColorScheme) {
        let fillOpacity = appearance == .dark ? Self.darkFillOpacity : Self.lightFillOpacity
        self.fillOpacity = fillOpacity
        tint = theme.tint
        onTint = theme.onTint
        tintFill = theme.tint.opacity(fillOpacity)
        label = theme.neutral.label
        secondaryLabel = theme.neutral.secondaryLabel
        tertiaryLabel = theme.neutral.tertiaryLabel
        quaternaryLabel = theme.neutral.quaternaryLabel
        background = theme.neutral.background
        secondaryBackground = theme.neutral.secondaryBackground
        tertiaryBackground = theme.neutral.tertiaryBackground
        groupedBackground = theme.neutral.groupedBackground
        secondaryGroupedBackground = theme.neutral.secondaryGroupedBackground
        tertiaryGroupedBackground = theme.neutral.tertiaryGroupedBackground
        separator = theme.neutral.separator
        opaqueSeparator = theme.neutral.opaqueSeparator
        success = theme.status.success
        warning = theme.status.warning
        destructive = theme.status.destructive
        info = theme.status.info
        successFill = theme.status.success.opacity(fillOpacity)
        warningFill = theme.status.warning.opacity(fillOpacity)
        destructiveFill = theme.status.destructive.opacity(fillOpacity)
        infoFill = theme.status.info.opacity(fillOpacity)
        scrim = Color.black.opacity(appearance == .dark ? Self.darkScrimOpacity : Self.lightScrimOpacity)
    }

    public func softFill(_ color: Color) -> Color {
        color.opacity(fillOpacity)
    }
}
