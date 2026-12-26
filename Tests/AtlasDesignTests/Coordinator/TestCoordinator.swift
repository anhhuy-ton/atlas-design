import SwiftUI
@testable import AtlasDesign

@MainActor
final class TestCoordinator: ADCoordinator {
    @Published var path: [TestRoute] = []
    @Published var presentation: ADPresentation<TestRoute>?

    func rootView() -> some View {
        Text(verbatim: "Root")
    }

    func destination(for route: TestRoute) -> some View {
        Text(verbatim: String(describing: route))
    }
}
