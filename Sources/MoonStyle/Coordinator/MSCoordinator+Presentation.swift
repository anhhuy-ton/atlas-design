public extension MSCoordinator {
    func present(_ presentation: MSPresentation<Route>) {
        self.presentation = presentation
    }

    func dismiss() {
        presentation = nil
    }
}
