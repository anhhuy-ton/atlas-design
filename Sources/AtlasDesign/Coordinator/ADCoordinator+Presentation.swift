public extension ADCoordinator {
    func present(_ presentation: ADPresentation<Route>) {
        self.presentation = presentation
    }

    func dismiss() {
        presentation = nil
    }
}
