import SwiftUI

extension Binding {
    func filtered<Route: Hashable>(
        by matches: @escaping (MSPresentation<Route>) -> Bool
    ) -> Binding<MSPresentation<Route>?> where Value == MSPresentation<Route>? {
        Binding<MSPresentation<Route>?>(
            get: {
                wrappedValue.flatMap { matches($0) ? $0 : nil }
            },
            set: { newValue in
                if let newValue {
                    wrappedValue = newValue
                } else if let current = wrappedValue, matches(current) {
                    wrappedValue = nil
                }
            }
        )
    }
}
