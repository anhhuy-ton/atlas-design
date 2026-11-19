import CoreGraphics

public enum MoonButtonSize: Sendable, CaseIterable {
    case small
    case medium
    case large

    public var height: CGFloat {
        switch self {
        case .small: 36
        case .medium: 44
        case .large: 52
        }
    }

    public var horizontalPadding: CGFloat {
        switch self {
        case .small: 12
        case .medium: 16
        case .large: 24
        }
    }
}
