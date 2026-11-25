import SwiftUI

public enum MoonListRowAccessory {
    case none
    case disclosure
    case value(LocalizedStringKey)
    case toggle(Binding<Bool>)
    case badge(Int)
    case checkmark(isSelected: Bool)
}
