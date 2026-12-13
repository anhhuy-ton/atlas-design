import SwiftUI
@testable import MoonStyle

@MainActor
final class TestCoordinator: MSCoordinator {
    @Published var path: [TestRoute] = []
    @Published var presentation: MSPresentation<TestRoute>?

    func rootView() -> some View {
        Text(verbatim: "Root")
    }

    func destination(for route: TestRoute) -> some View {
        Text(verbatim: String(describing: route))
    }
}
