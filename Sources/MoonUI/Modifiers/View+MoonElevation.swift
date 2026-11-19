import SwiftUI

public extension View {
    func moonElevation(_ level: KeyPath<MoonElevation, MoonShadow>) -> some View {
        modifier(MoonElevationModifier(level: level))
    }
}
