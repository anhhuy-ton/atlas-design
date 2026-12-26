import SwiftUI

public extension View {
    func adElevation(_ level: KeyPath<ADElevation, ADShadow>) -> some View {
        modifier(ADElevationModifier(level: level))
    }
}
