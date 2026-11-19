import Testing
@testable import MoonUI

struct MoonMotionTests {
    @Test func reduceMotionRemovesAnimations() {
        #expect(MoonMotion.standard.press(reduceMotion: true) == nil)
        #expect(MoonMotion.standard.settle(reduceMotion: true) == nil)
    }

    @Test func animationsPlayWithoutReduceMotion() {
        #expect(MoonMotion.standard.press(reduceMotion: false) == MoonMotion.standard.press)
        #expect(MoonMotion.standard.settle(reduceMotion: false) == MoonMotion.standard.settle)
    }

    @Test func pressShrinksSlightly() {
        #expect(MoonMotion.standard.pressScale < 1)
        #expect(MoonMotion.standard.pressScale > 0.9)
    }
}
