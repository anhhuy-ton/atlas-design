import SwiftUI

public struct MoonShadow: Sendable, Equatable {
    public let color: Color
    public let radius: CGFloat
    public let y: CGFloat
    public let lightOpacity: Double
    public let darkOpacity: Double

    public init(color: Color, radius: CGFloat, y: CGFloat, lightOpacity: Double, darkOpacity: Double) {
        self.color = color
        self.radius = radius
        self.y = y
        self.lightOpacity = lightOpacity
        self.darkOpacity = darkOpacity
    }

    public func opacity(for appearance: ColorScheme) -> Double {
        appearance == .dark ? darkOpacity : lightOpacity
    }
}
