import SwiftUI

@MainActor
public protocol MSCoordinator: ObservableObject {
    associatedtype Route: Hashable
    associatedtype Root: View
    associatedtype Destination: View

    var path: [Route] { get set }
    var presentation: MSPresentation<Route>? { get set }

    @ViewBuilder func rootView() -> Root
    @ViewBuilder func destination(for route: Route) -> Destination
}
