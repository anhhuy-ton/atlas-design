import SwiftUI

public struct MoonPressableButtonStyle: ButtonStyle {
    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        MoonPressableLabel(configuration: configuration)
    }
}
