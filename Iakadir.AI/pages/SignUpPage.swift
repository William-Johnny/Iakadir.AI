import SwiftUI

struct SignupView: View {
    @State private var fullName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var isLoading = false
    @State private var errorMessage: String?
    @State private var goToHome = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 32) {
                Image("robot")
                
                VStack(spacing: 12) {
                    Text("Inscris-toi")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)

                    HStack(spacing: 6) {
                        Text("Déjà un compte ?")
                            .foregroundColor(.white.opacity(0.7))
                        NavigationLink {
                            LoginView()
                        } label: {
                            Text("Connecte-toi")
                            .foregroundColor(Color("pastel_green"))
                            .bold()
                        }
                    }
                }

                VStack(spacing: 0) {
                    InputRow(icon: "person", placeholder: "Nom complet", text: $fullName)
                    Divider()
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
                    signUp()
                } label: {
                    HStack {
                        if isLoading {
                            ProgressView()
                        } else {
                            Text("M’inscrire")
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

    func signUp() {
        isLoading = true
        errorMessage = nil

        Task {
            do {
                try await SupabaseAuthService.shared.signUp(
                    email: email,
                    password: password,
                    fullName: fullName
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

struct InputRow: View {
    let icon: String
    let placeholder: String
    @Binding var text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.green)
                .frame(width: 24)

            TextField(placeholder, text: $text)
                .autocapitalization(.none)
        }
        .padding()
    }
}

struct SecureInputRow: View {
    let placeholder: String
    @Binding var text: String
    @State private var isSecure = true

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "lock")
                .foregroundColor(.green)
                .frame(width: 24)

            if isSecure {
                SecureField(placeholder, text: $text)
            } else {
                TextField(placeholder, text: $text)
            }

            Button {
                isSecure.toggle()
            } label: {
                Image(systemName: isSecure ? "eye.slash" : "eye")
                    .foregroundColor(.gray)
            }
        }
        .padding()
    }
}

import Foundation
import Supabase

final class SupabaseAuthService {
    static let shared = SupabaseAuthService()
    private init() {}

    func signUp(email: String, password: String, fullName: String) async throws {
        let response = try await supabase.auth.signUp(
            email: email,
            password: password,
            data: [
                "full_name": .string(fullName)
            ]
        )

        print("User signed up:", response.user.id)
    }
    
    func signIn(email: String, password: String) async throws {
        try await supabase.auth.signIn(
            email: email,
            password: password
        )
    }
    
    var currentUserName: String? {
        supabase.auth.currentUser?
            .userMetadata["full_name"]?
            .stringValue
    }
}

import Supabase

let supabase = SupabaseClient(
    supabaseURL: URL(string: "https://uswivdagsjfxhrqflltd.supabase.co")!,
    supabaseKey: "sb_publishable_eodETu8kULuNipabUM6n0Q_SrnKq4Wq"
)

#Preview {
    SignupView()
}
