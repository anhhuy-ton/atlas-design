import SwiftUI

public struct MSTheme: Sendable, Equatable {
    public let tint: Color
    public let onTint: Color
    public let status: MSStatusColors
    public let spacing: MSSpacing
    public let shapes: MSShapes
    public let elevation: MSElevation
    public let interaction: MSInteraction
    public let stroke: MSStroke
    public let motion: MSMotion

    public init(
        tint: Color,
        onTint: Color = .white,
        status: MSStatusColors = .system,
        spacing: MSSpacing = .standard,
        shapes: MSShapes = .standard,
        elevation: MSElevation = .standard,
        interaction: MSInteraction = .standard,
        stroke: MSStroke = .standard,
        motion: MSMotion = .standard
    ) {
        self.tint = tint
        self.onTint = onTint
        self.status = status
        self.spacing = spacing
        self.shapes = shapes
        self.elevation = elevation
        self.interaction = interaction
        self.stroke = stroke
        self.motion = motion
    }

    public func colors(for appearance: ColorScheme) -> MSColors {
        MSColors(theme: self, appearance: appearance)
    }
}

public extension MSTheme {
    static let standard = MSTheme(tint: .accentColor)
}
