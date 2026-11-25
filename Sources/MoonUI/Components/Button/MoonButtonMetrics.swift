import SwiftUI

struct MoonButtonMetrics: Equatable {
    static let minimumHitHeight: CGFloat = 44

    let height: CGFloat
    let horizontalPadding: CGFloat
    let textStyle: MoonTextStyle
    let weight: Font.Weight
    let isCapsule: Bool

    init(controlSize: ControlSize) {
        switch controlSize {
        case .mini, .small:
            self.init(height: 34, horizontalPadding: 14, textStyle: .subheadline, weight: .semibold, isCapsule: true)
        case .large, .extraLarge:
            self.init(height: 50, horizontalPadding: 20, textStyle: .headline, weight: .semibold, isCapsule: false)
        default:
            self.init(height: 44, horizontalPadding: 16, textStyle: .headline, weight: .semibold, isCapsule: false)
        }
    }

    private init(height: CGFloat, horizontalPadding: CGFloat, textStyle: MoonTextStyle, weight: Font.Weight, isCapsule: Bool) {
        self.height = height
        self.horizontalPadding = horizontalPadding
        self.textStyle = textStyle
        self.weight = weight
        self.isCapsule = isCapsule
    }

    func hitInset(forHeight scaledHeight: CGFloat) -> CGFloat {
        max(0, (Self.minimumHitHeight - scaledHeight) / 2)
    }
}
