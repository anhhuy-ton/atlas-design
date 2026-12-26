import Testing
@testable import AtlasDesign

@MainActor
struct ADCoordinatorPresentationTests {
    @Test func presentSheet() {
        let coordinator = TestCoordinator()
        coordinator.present(.sheet(.settings))
        #expect(coordinator.presentation == .sheet(.settings))
    }

    @Test func presentFullScreenCover() {
        let coordinator = TestCoordinator()
        coordinator.present(.fullScreenCover(.profile))
        #expect(coordinator.presentation == .fullScreenCover(.profile))
    }

    @Test func dismissClearsPresentation() {
        let coordinator = TestCoordinator()
        coordinator.present(.sheet(.settings))
        coordinator.dismiss()
        #expect(coordinator.presentation == nil)
    }

    @Test func presentReplacesCurrentPresentation() {
        let coordinator = TestCoordinator()
        coordinator.present(.sheet(.settings))
        coordinator.present(.fullScreenCover(.profile))
        #expect(coordinator.presentation == .fullScreenCover(.profile))
    }

    @Test func presentationLeavesStackUntouched() {
        let coordinator = TestCoordinator()
        coordinator.push(.detail(1))
        coordinator.present(.sheet(.settings))
        coordinator.dismiss()
        #expect(coordinator.path == [.detail(1)])
    }
}
