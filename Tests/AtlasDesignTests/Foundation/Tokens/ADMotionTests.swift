import SwiftUI
import Testing
@testable import AtlasDesign

struct ADMotionTests {
    private let motion = ADMotion.standard

    @Test func animationsPlayWithoutReduceMotion() {
        #expect(motion.animation(\.press, reduceMotion: false) == motion.press)
        #expect(motion.animation(\.standard, reduceMotion: false) == motion.standard)
        #expect(motion.animation(\.playful, reduceMotion: false) == motion.playful)
    }

    @Test func reduceMotionRemovesPressFeedback() {
        #expect(motion.animation(\.press, reduceMotion: true) == nil)
    }

    @Test func reduceMotionFallsBackToCrossfade() {
        #expect(motion.animation(\.standard, reduceMotion: true) == motion.reduced)
        #expect(motion.animation(\.playful, reduceMotion: true) == motion.reduced)
    }
}
