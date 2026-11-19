import SwiftUI

struct ComponentScreen: View {
    let component: GalleryComponent

    var body: some View {
        GalleryScreen(title: component.title) {
            switch component {
            case .text: TextGallery()
            case .icon: IconGallery()
            case .button: ButtonGallery()
            case .textField: TextFieldGallery()
            case .card: CardGallery()
            case .spinner: SpinnerGallery()
            case .emptyState: EmptyStateGallery()
            }
        }
    }
}
