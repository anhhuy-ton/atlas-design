@MainActor
public protocol MSChildCoordinator: MSCoordinator {
    var onFinish: (() -> Void)? { get set }
}

public extension MSChildCoordinator {
    func finish() {
        onFinish?()
    }
}
