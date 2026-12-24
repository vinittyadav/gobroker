import SwiftUI

struct SignUpView: View {
    @EnvironmentObject var auth: AuthStore

    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var role: Role = .buyer
    @State private var errorText = ""
    @State private var loading = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Create account")
                    .font(.title.bold())

                TextField("Full name", text: $name)
                    .textContentType(.name)
                    .textFieldStyle(.roundedBorder)

                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textFieldStyle(.roundedBorder)

                SecureField("Password (min 8 characters)", text: $password)
                    .textFieldStyle(.roundedBorder)

                Text("I am a")
                    .font(.headline)
                    .padding(.top, 8)

                ForEach(Role.allCases) { r in
                    Button {
                        role = r
                    } label: {
                        HStack {
                            Text(r.rawValue)
                                .foregroundStyle(.primary)
                            Spacer()
                            if role == r {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(.blue)
                            }
                        }
                        .padding()
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(role == r ? Color.blue : Color.gray.opacity(0.3), lineWidth: 2)
                        )
                    }
                }

                if !errorText.isEmpty {
                    Text(errorText).foregroundStyle(.red)
                }

                Button(action: submit) {
                    Text(loading ? "Creating..." : "Sign Up")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .disabled(loading)
            }
            .padding(24)
        }
        .navigationBarTitleDisplayMode(.inline)
    }

    func submit() {
        errorText = ""
        loading = true
        Task {
            do {
                let token = try await AuthService.register(name: name, email: email, password: password, role: role)
                auth.signIn(token: token)
            } catch {
                errorText = error.localizedDescription
                loading = false
            }
        }
    }
}
