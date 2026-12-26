@MainActor
public final class ADChildCoordinators {
    private var children: [ObjectIdentifier: AnyObject] = [:]

    public init() {}

    public var count: Int {
        children.count
    }

    public func contains(_ child: some ADChildCoordinator) -> Bool {
        children[ObjectIdentifier(child)] != nil
    }

    public func start<Child: ADChildCoordinator>(_ child: Child, onFinish: @escaping () -> Void) {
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
