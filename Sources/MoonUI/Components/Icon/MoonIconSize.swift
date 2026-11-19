import CoreGraphics

public enum MoonIconSize: Sendable, CaseIterable {
    case small
    case medium
    case large

    public var points: CGFloat {
        switch self {
        case .small: 16
        case .medium: 20
        case .large: 24
        }
    }
}
