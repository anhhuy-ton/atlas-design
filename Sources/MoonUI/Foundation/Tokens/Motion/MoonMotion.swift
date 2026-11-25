import SwiftUI

public struct MoonMotion: Sendable, Equatable {
    public let press: Animation
    public let standard: Animation
    public let playful: Animation
    public let reduced: Animation

    public init(press: Animation, standard: Animation, playful: Animation, reduced: Animation) {
        self.press = press
        self.standard = standard
        self.playful = playful
        self.reduced = reduced
    }

    public func animation(_ token: KeyPath<MoonMotion, Animation>, reduceMotion: Bool) -> Animation? {
        guard reduceMotion else { return self[keyPath: token] }
        return token == \MoonMotion.press ? nil : reduced
    }
}

public extension MoonMotion {
    static let standard = MoonMotion(
        press: .easeOut(duration: 0.12),
        standard: .spring(duration: 0.35, bounce: 0),
        playful: .spring(duration: 0.45, bounce: 0.2),
        reduced: .easeInOut(duration: 0.2)
    )
}
