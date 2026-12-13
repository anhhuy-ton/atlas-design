import MoonStyle
import SwiftUI

@MainActor
final class CoordinatorDemoCoordinator: MSCoordinator {
    @Published var path: [CoordinatorDemoRoute] = []
    @Published var presentation: MSPresentation<CoordinatorDemoRoute>?
    @Published private var onboarding: OnboardingDemoCoordinator?
    @Published private var finishedOnboardingCount = 0
    private let children = MSChildCoordinators()
    private let onClose: () -> Void

    init(onClose: @escaping () -> Void) {
        self.onClose = onClose
    }

    func rootView() -> some View {
        screen(depth: 0)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close", action: onClose)
                }
            }
    }

    func destination(for route: CoordinatorDemoRoute) -> some View {
        switch route {
        case .screen(let depth):
            screen(depth: depth)
        case .settings:
            CoordinatorDemoSettings { [weak self] in self?.dismiss() }
        case .onboarding:
            if let onboarding {
                MSCoordinatorView(onboarding)
            }
        }
    }

    private func screen(depth: Int) -> CoordinatorDemoScreen {
        CoordinatorDemoScreen(
            depth: depth,
            finishedOnboardingCount: finishedOnboardingCount,
            onPush: { [weak self] in self?.push(.screen(depth: depth + 1)) },
            onPop: { [weak self] in self?.pop() },
            onPopToRoot: { [weak self] in self?.popToRoot() },
            onPresentSheet: { [weak self] in self?.present(.sheet(.settings)) },
            onStartChild: { [weak self] in self?.startOnboarding() }
        )
    }

    private func startOnboarding() {
        let child = OnboardingDemoCoordinator()
        children.start(child) { [weak self] in
            self?.dismiss()
            self?.onboarding = nil
            self?.finishedOnboardingCount += 1
        }
        onboarding = child
        present(.fullScreenCover(.onboarding))
    }
}
