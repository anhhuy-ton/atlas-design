import SwiftUI

public struct MoonTypography: Sendable, Equatable {
    public let displayLarge: MoonTextStyle
    public let displayMedium: MoonTextStyle
    public let displaySmall: MoonTextStyle
    public let headlineLarge: MoonTextStyle
    public let headlineMedium: MoonTextStyle
    public let headlineSmall: MoonTextStyle
    public let titleLarge: MoonTextStyle
    public let titleMedium: MoonTextStyle
    public let titleSmall: MoonTextStyle
    public let bodyLarge: MoonTextStyle
    public let bodyMedium: MoonTextStyle
    public let bodySmall: MoonTextStyle
    public let labelLarge: MoonTextStyle
    public let labelMedium: MoonTextStyle
    public let labelSmall: MoonTextStyle

    public init(
        displayLarge: MoonTextStyle,
        displayMedium: MoonTextStyle,
        displaySmall: MoonTextStyle,
        headlineLarge: MoonTextStyle,
        headlineMedium: MoonTextStyle,
        headlineSmall: MoonTextStyle,
        titleLarge: MoonTextStyle,
        titleMedium: MoonTextStyle,
        titleSmall: MoonTextStyle,
        bodyLarge: MoonTextStyle,
        bodyMedium: MoonTextStyle,
        bodySmall: MoonTextStyle,
        labelLarge: MoonTextStyle,
        labelMedium: MoonTextStyle,
        labelSmall: MoonTextStyle
    ) {
        self.displayLarge = displayLarge
        self.displayMedium = displayMedium
        self.displaySmall = displaySmall
        self.headlineLarge = headlineLarge
        self.headlineMedium = headlineMedium
        self.headlineSmall = headlineSmall
        self.titleLarge = titleLarge
        self.titleMedium = titleMedium
        self.titleSmall = titleSmall
        self.bodyLarge = bodyLarge
        self.bodyMedium = bodyMedium
        self.bodySmall = bodySmall
        self.labelLarge = labelLarge
        self.labelMedium = labelMedium
        self.labelSmall = labelSmall
    }
}

public extension MoonTypography {
    static let standard = MoonTypography(
        displayLarge: MoonTextStyle(size: 57, lineHeight: 64, weight: .regular, tracking: -0.25, relativeTo: .largeTitle),
        displayMedium: MoonTextStyle(size: 45, lineHeight: 52, weight: .regular, tracking: 0, relativeTo: .largeTitle),
        displaySmall: MoonTextStyle(size: 36, lineHeight: 44, weight: .regular, tracking: 0, relativeTo: .largeTitle),
        headlineLarge: MoonTextStyle(size: 32, lineHeight: 40, weight: .regular, tracking: 0, relativeTo: .title),
        headlineMedium: MoonTextStyle(size: 28, lineHeight: 36, weight: .regular, tracking: 0, relativeTo: .title),
        headlineSmall: MoonTextStyle(size: 24, lineHeight: 32, weight: .regular, tracking: 0, relativeTo: .title2),
        titleLarge: MoonTextStyle(size: 22, lineHeight: 28, weight: .regular, tracking: 0, relativeTo: .title3),
        titleMedium: MoonTextStyle(size: 16, lineHeight: 24, weight: .medium, tracking: 0.15, relativeTo: .headline),
        titleSmall: MoonTextStyle(size: 14, lineHeight: 20, weight: .medium, tracking: 0.1, relativeTo: .subheadline),
        bodyLarge: MoonTextStyle(size: 16, lineHeight: 24, weight: .regular, tracking: 0.5, relativeTo: .body),
        bodyMedium: MoonTextStyle(size: 14, lineHeight: 20, weight: .regular, tracking: 0.25, relativeTo: .callout),
        bodySmall: MoonTextStyle(size: 12, lineHeight: 16, weight: .regular, tracking: 0.4, relativeTo: .footnote),
        labelLarge: MoonTextStyle(size: 14, lineHeight: 20, weight: .medium, tracking: 0.1, relativeTo: .callout),
        labelMedium: MoonTextStyle(size: 12, lineHeight: 16, weight: .medium, tracking: 0.5, relativeTo: .caption),
        labelSmall: MoonTextStyle(size: 11, lineHeight: 16, weight: .medium, tracking: 0.5, relativeTo: .caption2)
    )
}
