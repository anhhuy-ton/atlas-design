import SwiftUI
import UIKit

public struct MoonColors: Sendable, Equatable {
    private static let lightFillOpacity = 0.15
    private static let darkFillOpacity = 0.22
    private static let lightScrimOpacity = 0.4
    private static let darkScrimOpacity = 0.6

    public let tint: Color
    public let onTint: Color
    public let tintFill: Color

    public let label = Color(uiColor: .label)
    public let secondaryLabel = Color(uiColor: .secondaryLabel)
    public let tertiaryLabel = Color(uiColor: .tertiaryLabel)
    public let quaternaryLabel = Color(uiColor: .quaternaryLabel)

    public let background = Color(uiColor: .systemBackground)
    public let secondaryBackground = Color(uiColor: .secondarySystemBackground)
    public let tertiaryBackground = Color(uiColor: .tertiarySystemBackground)

    public let groupedBackground = Color(uiColor: .systemGroupedBackground)
    public let secondaryGroupedBackground = Color(uiColor: .secondarySystemGroupedBackground)
    public let tertiaryGroupedBackground = Color(uiColor: .tertiarySystemGroupedBackground)

    public let fill = Color(uiColor: .systemFill)
    public let secondaryFill = Color(uiColor: .secondarySystemFill)
    public let tertiaryFill = Color(uiColor: .tertiarySystemFill)
    public let quaternaryFill = Color(uiColor: .quaternarySystemFill)

    public let separator = Color(uiColor: .separator)
    public let opaqueSeparator = Color(uiColor: .opaqueSeparator)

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

    init(theme: MoonTheme, appearance: ColorScheme) {
        let fillOpacity = appearance == .dark ? Self.darkFillOpacity : Self.lightFillOpacity
        self.fillOpacity = fillOpacity
        tint = theme.tint
        onTint = theme.onTint
        tintFill = theme.tint.opacity(fillOpacity)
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
