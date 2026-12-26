import SwiftUI
import Testing
import UIKit
@testable import AtlasDesign

struct ColorHexTests {
    @Test func parsesRedGreenBlueChannels() {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0

        UIColor(Color(hex: 0xFF8000, opacity: 0.5)).getRed(&red, green: &green, blue: &blue, alpha: &alpha)

        #expect(abs(red - 1) < 0.001)
        #expect(abs(green - 128.0 / 255.0) < 0.001)
        #expect(abs(blue) < 0.001)
        #expect(abs(alpha - 0.5) < 0.001)
    }
}
