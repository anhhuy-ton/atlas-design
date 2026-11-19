import CoreGraphics

public enum MoonSpinnerSize: Sendable, CaseIterable {
    case small
    case medium
    case large

    public var diameter: CGFloat {
        switch self {
        case .small: 16
        case .medium: 24
        case .large: 32
        }
    }

    public var lineWidth: CGFloat {
        switch self {
        case .small: 2
        case .medium: 2
        case .large: 3
        }
    }
}
