import Testing
@testable import MoonStyle

@MainActor
struct MSChildCoordinatorsTests {
    @Test func startKeepsChild() {
        let children = MSChildCoordinators()
        let child = TestChildCoordinator()
        children.start(child) {}
        #expect(children.contains(child))
        #expect(children.count == 1)
    }

    @Test func finishRemovesChildAndNotifiesParentOnce() {
        let children = MSChildCoordinators()
        let child = TestChildCoordinator()
        var finishCount = 0
        children.start(child) { finishCount += 1 }
        child.finish()
        child.finish()
        #expect(!children.contains(child))
        #expect(finishCount == 1)
    }

    @Test func finishRemovesOnlyThatChild() {
        let children = MSChildCoordinators()
        let first = TestChildCoordinator()
        let second = TestChildCoordinator()
        children.start(first) {}
        children.start(second) {}
        first.finish()
        #expect(!children.contains(first))
        #expect(children.contains(second))
    }

    @Test func childrenAreRetainedUntilFinished() {
        let children = MSChildCoordinators()
        weak var weakChild: TestChildCoordinator?
        do {
            let child = TestChildCoordinator()
            weakChild = child
            children.start(child) {}
        }
        #expect(weakChild != nil)
        weakChild?.finish()
        #expect(weakChild == nil)
    }

    @Test func finishWithoutParentDoesNothing() {
        let child = TestChildCoordinator()
        child.finish()
        #expect(child.onFinish == nil)
    }
}
