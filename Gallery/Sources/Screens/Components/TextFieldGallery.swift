import MoonUI
import SwiftUI

struct TextFieldGallery: View {
    @Environment(\.moonTheme) private var theme
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var nickname = ""
    @State private var disabledValue = "Read only"

    var body: some View {
        GalleryScreen(.textField) {
            GallerySection("Filled") {
                VStack(spacing: theme.spacing.medium) {
                    MoonTextField("Name", text: $name, placeholder: "Jane Doe", helperText: "Shown on your profile.")
                        .textContentType(.name)
                    MoonTextField(
                        "Email",
                        text: $email,
                        placeholder: "you@example.com",
                        helperText: isEmailInvalid ? "Enter an email address with an @." : "We never share it.",
                        isError: isEmailInvalid
                    )
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    MoonTextField("Password", text: $password, placeholder: "At least 8 characters", isSecure: true)
                        .textContentType(.newPassword)
                }
            }
            GallerySection("Plain on a grouped row") {
                MoonCard {
                    MoonTextField("Nickname", text: $nickname, placeholder: "Nickname", variant: .plain)
                }
            }
            GallerySection("Disabled") {
                MoonTextField("Account ID", text: $disabledValue)
                    .disabled(true)
            }
        }
    }

    private var isEmailInvalid: Bool {
        !email.isEmpty && !email.contains("@")
    }
}
