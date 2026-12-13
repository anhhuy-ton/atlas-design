import SwiftUI

public extension View {
    func msElevation(_ level: KeyPath<MSElevation, MSShadow>) -> some View {
        modifier(MSElevationModifier(level: level))
    }
}
