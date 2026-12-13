@MainActor
public final class MSChildCoordinators {
    private var children: [ObjectIdentifier: AnyObject] = [:]

    public init() {}

    public var count: Int {
        children.count
    }

    public func contains(_ child: some MSChildCoordinator) -> Bool {
        children[ObjectIdentifier(child)] != nil
    }

    public func start<Child: MSChildCoordinator>(_ child: Child, onFinish: @escaping () -> Void) {
        children[ObjectIdentifier(child)] = child
        child.onFinish = { [weak self, weak child] in
            guard let self, let child, self.remove(child) else { return }
            onFinish()
        }
    }

    private func remove(_ child: AnyObject) -> Bool {
        children.removeValue(forKey: ObjectIdentifier(child)) != nil
    }
}
