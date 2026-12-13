import MoonStyle
import SwiftUI

struct CoordinatorDemoFlow: View {
    @StateObject private var coordinator: CoordinatorDemoCoordinator

    init(onClose: @escaping () -> Void) {
        _coordinator = StateObject(wrappedValue: CoordinatorDemoCoordinator(onClose: onClose))
    }

    var body: some View {
        MSCoordinatorView(coordinator)
    }
}
