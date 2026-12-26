@MainActor
public protocol ADChildCoordinator: ADCoordinator {
    var onFinish: (() -> Void)? { get set }
}

public extension ADChildCoordinator {
    func finish() {
        onFinish?()
    }
}
