import SwiftUI
@testable import MoonStyle

@MainActor
final class TestChildCoordinator: MSChildCoordinator {
    @Published var path: [TestRoute] = []
    @Published var presentation: MSPresentation<TestRoute>?
    var onFinish: (() -> Void)?

    func rootView() -> some View {
        Text(verbatim: "Child")
    }

    func destination(for route: TestRoute) -> some View {
        Text(verbatim: String(describing: route))
    }
}
