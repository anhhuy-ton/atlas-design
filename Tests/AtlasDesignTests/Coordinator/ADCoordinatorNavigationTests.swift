import Testing
@testable import AtlasDesign

@MainActor
struct ADCoordinatorNavigationTests {
    @Test func pushAppendsRoutes() {
        let coordinator = TestCoordinator()
        coordinator.push(.detail(1))
        coordinator.push(.settings)
        #expect(coordinator.path == [.detail(1), .settings])
    }

    @Test func popRemovesLastRoute() {
        let coordinator = TestCoordinator()
        coordinator.setStack([.detail(1), .settings])
        coordinator.pop()
        #expect(coordinator.path == [.detail(1)])
    }

    @Test func popOnEmptyStackDoesNothing() {
        let coordinator = TestCoordinator()
        coordinator.pop()
        #expect(coordinator.path.isEmpty)
    }

    @Test func popToRootClearsStack() {
        let coordinator = TestCoordinator()
        coordinator.setStack([.detail(1), .settings, .profile])
        coordinator.popToRoot()
        #expect(coordinator.path.isEmpty)
    }

    @Test func popToKeepsRoutesUpToTheLastMatch() {
        let coordinator = TestCoordinator()
        coordinator.setStack([.settings, .detail(1), .settings, .profile])
        coordinator.popTo(.settings)
        #expect(coordinator.path == [.settings, .detail(1), .settings])
    }

    @Test func popToMissingRouteLeavesStackUnchanged() {
        let coordinator = TestCoordinator()
        coordinator.setStack([.detail(1), .settings])
        coordinator.popTo(.profile)
        #expect(coordinator.path == [.detail(1), .settings])
    }

    @Test func setStackReplacesRoutes() {
        let coordinator = TestCoordinator()
        coordinator.push(.profile)
        coordinator.setStack([.detail(2), .detail(3)])
        #expect(coordinator.path == [.detail(2), .detail(3)])
    }
}
