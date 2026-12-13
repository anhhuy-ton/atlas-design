import SwiftUI

public struct MSPressableButtonStyle: ButtonStyle {
    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        MSPressableLabel(configuration: configuration)
    }
}
