import SwiftUI

public struct ADTheme: Sendable, Equatable {
    public let tint: Color
    public let onTint: Color
    public let neutral: ADNeutralColors
    public let status: ADStatusColors
    public let spacing: ADSpacing
    public let shapes: ADShapes
    public let elevation: ADElevation
    public let interaction: ADInteraction
    public let stroke: ADStroke
    public let motion: ADMotion

    public init(
        tint: Color,
        onTint: Color = .white,
        neutral: ADNeutralColors = .system,
        status: ADStatusColors = .system,
        spacing: ADSpacing = .standard,
        shapes: ADShapes = .standard,
        elevation: ADElevation = .standard,
        interaction: ADInteraction = .standard,
        stroke: ADStroke = .standard,
        motion: ADMotion = .standard
    ) {
        self.tint = tint
        self.onTint = onTint
        self.neutral = neutral
        self.status = status
        self.spacing = spacing
        self.shapes = shapes
        self.elevation = elevation
        self.interaction = interaction
        self.stroke = stroke
        self.motion = motion
    }

    public func colors(for appearance: ColorScheme) -> ADColors {
        ADColors(theme: self, appearance: appearance)
    }
}

public extension ADTheme {
    static let standard = ADTheme(tint: .accentColor)
}
