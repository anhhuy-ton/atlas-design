import SwiftUI

public struct ADCoordinatorView<Coordinator: ADCoordinator>: View {
    @ObservedObject private var coordinator: Coordinator

    public init(_ coordinator: Coordinator) {
        self.coordinator = coordinator
    }

    public var body: some View {
        NavigationStack(path: $coordinator.path) {
            coordinator.rootView()
                .navigationDestination(for: Coordinator.Route.self) { route in
                    coordinator.destination(for: route)
                }
        }
        .sheet(item: $coordinator.presentation.filtered { $0.sheetRoute != nil }) { presentation in
            coordinator.destination(for: presentation.route)
        }
        .fullScreenCover(item: $coordinator.presentation.filtered { $0.coverRoute != nil }) { presentation in
            coordinator.destination(for: presentation.route)
        }
    }
}
