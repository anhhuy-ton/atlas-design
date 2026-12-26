import SwiftUI

extension Binding {
    func filtered<Route: Hashable>(
        by matches: @escaping (ADPresentation<Route>) -> Bool
    ) -> Binding<ADPresentation<Route>?> where Value == ADPresentation<Route>? {
        Binding<ADPresentation<Route>?>(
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
