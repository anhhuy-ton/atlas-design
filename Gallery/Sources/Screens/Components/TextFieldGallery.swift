import MoonUI
import SwiftUI

struct TextFieldGallery: View {
    @Environment(\.moonTheme) private var theme
    @State private var name = ""
    @State private var email = ""
    @State private var filledName = ""
    @State private var disabledValue = "Read only"

    var body: some View {
        GalleryScreen(.textField) {
            GallerySection("Outlined") {
                VStack(spacing: theme.spacing.medium) {
                    MoonTextField("Name", text: $name, placeholder: "Jane Doe", supportingText: "Shown on your profile.")
                    MoonTextField(
                        "Email",
                        text: $email,
                        placeholder: "you@example.com",
                        supportingText: isEmailInvalid ? "Enter a valid email" : "We never share it",
                        isError: isEmailInvalid
                    )
                }
            }
            GallerySection("Filled") {
                MoonTextField("Search", text: $filledName, placeholder: "Search…", variant: .filled)
            }
            GallerySection("Disabled") {
                VStack(spacing: theme.spacing.medium) {
                    MoonTextField("Outlined", text: $disabledValue)
                    MoonTextField("Filled", text: $disabledValue, variant: .filled)
                }
                .disabled(true)
            }
        }
    }

    private var isEmailInvalid: Bool {
        !email.isEmpty && !email.contains("@")
    }
}
