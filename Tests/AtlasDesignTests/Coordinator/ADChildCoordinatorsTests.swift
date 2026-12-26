import Testing
@testable import AtlasDesign

@MainActor
struct ADChildCoordinatorsTests {
    @Test func startKeepsChild() {
        let children = ADChildCoordinators()
        let child = TestChildCoordinator()
        children.start(child) {}
        #expect(children.contains(child))
        #expect(children.count == 1)
    }

    @Test func finishRemovesChildAndNotifiesParentOnce() {
        let children = ADChildCoordinators()
        let child = TestChildCoordinator()
        var finishCount = 0
        children.start(child) { finishCount += 1 }
        child.finish()
        child.finish()
        #expect(!children.contains(child))
        #expect(finishCount == 1)
    }

    @Test func finishRemovesOnlyThatChild() {
        let children = ADChildCoordinators()
        let first = TestChildCoordinator()
        let second = TestChildCoordinator()
        children.start(first) {}
        children.start(second) {}
        first.finish()
        #expect(!children.contains(first))
        #expect(children.contains(second))
    }

    @Test func childrenAreRetainedUntilFinished() {
        let children = ADChildCoordinators()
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
