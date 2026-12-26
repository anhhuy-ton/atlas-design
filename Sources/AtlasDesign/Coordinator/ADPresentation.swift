public enum ADPresentation<Route: Hashable>: Hashable, Identifiable {
    case sheet(Route)
    case fullScreenCover(Route)

    public var id: Self { self }

    public var route: Route {
        switch self {
        case .sheet(let route), .fullScreenCover(let route): route
        }
    }

    public var sheetRoute: Route? {
        guard case .sheet(let route) = self else { return nil }
        return route
    }

    public var coverRoute: Route? {
        guard case .fullScreenCover(let route) = self else { return nil }
        return route
    }
}
