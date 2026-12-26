import SwiftUI
@testable import AtlasDesign

@MainActor
final class TestChildCoordinator: ADChildCoordinator {
    @Published var path: [TestRoute] = []
    @Published var presentation: ADPresentation<TestRoute>?
    var onFinish: (() -> Void)?

    func rootView() -> some View {
        Text(verbatim: "Child")
    }

    func destination(for route: TestRoute) -> some View {
        Text(verbatim: String(describing: route))
    }
}
