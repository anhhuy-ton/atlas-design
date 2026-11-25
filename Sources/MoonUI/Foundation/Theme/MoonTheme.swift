import SwiftUI

public struct MoonTheme: Sendable, Equatable {
    public let tint: Color
    public let onTint: Color
    public let status: MoonStatusColors
    public let spacing: MoonSpacing
    public let shapes: MoonShapes
    public let elevation: MoonElevation
    public let interaction: MoonInteraction
    public let stroke: MoonStroke
    public let motion: MoonMotion

    public init(
        tint: Color,
        onTint: Color = .white,
        status: MoonStatusColors = .system,
        spacing: MoonSpacing = .standard,
        shapes: MoonShapes = .standard,
        elevation: MoonElevation = .standard,
        interaction: MoonInteraction = .standard,
        stroke: MoonStroke = .standard,
        motion: MoonMotion = .standard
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

    public func colors(for appearance: ColorScheme) -> MoonColors {
        MoonColors(theme: self, appearance: appearance)
    }
}

public extension MoonTheme {
    static let standard = MoonTheme(tint: .accentColor)
}
