import SwiftUI

public struct MoonTextStyle: Sendable, Equatable {
    public let size: CGFloat
    public let lineHeight: CGFloat
    public let weight: Font.Weight
    public let tracking: CGFloat
    public let relativeTo: Font.TextStyle

    public init(
        size: CGFloat,
        lineHeight: CGFloat,
        weight: Font.Weight,
        tracking: CGFloat,
        relativeTo: Font.TextStyle
    ) {
        self.size = size
        self.lineHeight = lineHeight
        self.weight = weight
        self.tracking = tracking
        self.relativeTo = relativeTo
    }
}
