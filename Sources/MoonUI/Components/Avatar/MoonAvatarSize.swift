import CoreGraphics

public enum MoonAvatarSize: Sendable, CaseIterable {
    case small
    case medium
    case large

    var diameter: CGFloat {
        switch self {
        case .small: 28
        case .medium: 40
        case .large: 64
        }
    }

    var textStyle: MoonTextStyle {
        switch self {
        case .small: .caption1
        case .medium: .headline
        case .large: .title2
        }
    }
}
