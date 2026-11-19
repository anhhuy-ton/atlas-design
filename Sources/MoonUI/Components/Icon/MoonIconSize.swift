import CoreGraphics

public enum MoonIconSize: Sendable, CaseIterable {
    case small
    case medium
    case large

    public var points: CGFloat {
        switch self {
        case .small: 18
        case .medium: 24
        case .large: 40
        }
    }
}
