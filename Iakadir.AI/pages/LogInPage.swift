import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var isLoading = false
    @State private var errorMessage: String?
    @State private var goToHome = false
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 32) {
                Image("robot")

                VStack(spacing: 12) {
                    Text("Connecte-toi")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)

                    HStack(spacing: 6) {
                        Text("Tu n'as pas de compte ?")
                            .foregroundColor(.white.opacity(0.7))
                        Button {
                            dismiss()
                        } label: {
                            Text("Inscris-toi")
                                .foregroundColor(Color("pastel_green"))
                                .bold()
                        }
                    }
                }

                VStack(spacing: 0) {
                    InputRow(icon: "envelope", placeholder: "Email", text: $email)
                    Divider()
                    SecureInputRow(placeholder: "Mot de passe", text: $password)
                }
                .background(Color.white)
                .cornerRadius(20)
                .padding(.horizontal)

                if let errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                }

                Button {
                    signIn()
                } label: {
                    HStack {
                        if isLoading {
                            ProgressView()
                        } else {
                            Text("Se connecter")
                                .font(.headline)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.white)
                    .foregroundColor(.black)
                    .cornerRadius(30)
                }
                .padding(.horizontal)
                .disabled(isLoading)

                Spacer()
            }
            .padding(.top, 60)
        }
        .navigationDestination(isPresented: $goToHome) {
            HomeView()
        }
    }

    func signIn() {
        isLoading = true
        errorMessage = nil

        Task {
            do {
                try await SupabaseAuthService.shared.signIn(
                    email: email,
                    password: password
                )

                await MainActor.run {
                    goToHome = true
                }

            } catch {
                await MainActor.run {
                    errorMessage = error.localizedDescription
                }
            }

            await MainActor.run {
                isLoading = false
            }
        }
    }
}


#Preview {
    SignupView()
}
