import SwiftUI

public struct MoonMotion: Sendable {
    public let press: Animation
    public let pressScale: CGFloat
    public let settle: Animation

    public init(press: Animation, pressScale: CGFloat, settle: Animation) {
        self.press = press
        self.pressScale = pressScale
        self.settle = settle
    }

    public func press(reduceMotion: Bool) -> Animation? {
        reduceMotion ? nil : press
    }

    public func settle(reduceMotion: Bool) -> Animation? {
        reduceMotion ? nil : settle
    }
}

public extension MoonMotion {
    static let standard = MoonMotion(
        press: .easeOut(duration: 0.12),
        pressScale: 0.97,
        settle: .spring(duration: 0.4, bounce: 0)
    )
}
