import MoonStyle
import SwiftUI

@MainActor
final class OnboardingDemoCoordinator: MSChildCoordinator {
    private static let stepCount = 3

    @Published var path: [Int] = []
    @Published var presentation: MSPresentation<Int>?
    var onFinish: (() -> Void)?

    func rootView() -> some View {
        step(1)
    }

    func destination(for route: Int) -> some View {
        step(route)
    }

    private func step(_ number: Int) -> OnboardingDemoStep {
        OnboardingDemoStep(
            number: number,
            total: Self.stepCount,
            onNext: { [weak self] in self?.push(number + 1) },
            onFinish: { [weak self] in self?.finish() }
        )
    }
}
