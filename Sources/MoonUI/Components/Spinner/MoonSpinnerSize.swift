import CoreGraphics

public enum MoonSpinnerSize: Sendable, CaseIterable {
    case small
    case medium
    case large

    public var diameter: CGFloat {
        switch self {
        case .small: 24
        case .medium: 48
        case .large: 64
        }
    }

    public var lineWidth: CGFloat {
        switch self {
        case .small: 3
        case .medium: 4
        case .large: 6
        }
    }
}
