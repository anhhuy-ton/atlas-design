import SwiftUI

public struct ADPressableButtonStyle: ButtonStyle {
    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        ADPressableLabel(configuration: configuration)
    }
}
