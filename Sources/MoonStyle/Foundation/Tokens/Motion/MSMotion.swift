import SwiftUI

public struct MSMotion: Sendable, Equatable {
    public let press: Animation
    public let standard: Animation
    public let playful: Animation
    public let pulse: Animation
    public let reduced: Animation

    public init(press: Animation, standard: Animation, playful: Animation, pulse: Animation, reduced: Animation) {
        self.press = press
        self.standard = standard
        self.playful = playful
        self.pulse = pulse
        self.reduced = reduced
    }

    public func animation(_ token: KeyPath<MSMotion, Animation>, reduceMotion: Bool) -> Animation? {
        guard reduceMotion else { return self[keyPath: token] }
        return token == \MSMotion.press ? nil : reduced
    }
}

public extension MSMotion {
    static let standard = MSMotion(
        press: .easeOut(duration: 0.12),
        standard: .spring(duration: 0.35, bounce: 0),
        playful: .spring(duration: 0.45, bounce: 0.2),
        pulse: .easeInOut(duration: 1).repeatForever(autoreverses: true),
        reduced: .easeInOut(duration: 0.2)
    )
}
