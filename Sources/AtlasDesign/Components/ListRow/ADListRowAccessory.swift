import SwiftUI

public enum ADListRowAccessory {
    case none
    case disclosure
    case value(LocalizedStringKey)
    case toggle(Binding<Bool>)
    case badge(Int)
    case checkmark(isSelected: Bool)
}
