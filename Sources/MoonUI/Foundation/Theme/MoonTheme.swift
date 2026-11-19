import SwiftUI

public struct MoonTheme: Sendable, Equatable {
    public let lightColorScheme: MoonColorScheme
    public let darkColorScheme: MoonColorScheme
    public let typography: MoonTypography
    public let shapes: MoonShapes
    public let spacing: MoonSpacing
    public let elevation: MoonElevation
    public let stateLayer: MoonStateLayer
    public let stroke: MoonStroke

    public init(
        lightColorScheme: MoonColorScheme,
        darkColorScheme: MoonColorScheme,
        typography: MoonTypography = .standard,
        shapes: MoonShapes = .standard,
        spacing: MoonSpacing = .standard,
        elevation: MoonElevation = .standard,
        stateLayer: MoonStateLayer = .standard,
        stroke: MoonStroke = .standard
    ) {
        self.lightColorScheme = lightColorScheme
        self.darkColorScheme = darkColorScheme
        self.typography = typography
        self.shapes = shapes
        self.spacing = spacing
        self.elevation = elevation
        self.stateLayer = stateLayer
        self.stroke = stroke
    }

    public func colorScheme(for appearance: ColorScheme) -> MoonColorScheme {
        appearance == .dark ? darkColorScheme : lightColorScheme
    }
}
