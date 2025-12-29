import SwiftUI

struct ProSubscriptionView: View {
    @State private var selectedPlan: Plan = .weekly
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 28) {

                VStack(spacing: 1) {
                    
                    HStack {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                                .padding(12)
                                .background(Color.white.opacity(0.1))
                                .clipShape(Circle())
                        }

                        Spacer()
                    }
                    .padding(.horizontal)
                    .padding(.top, 12)
                    
                    Image("robot")
                    HStack(spacing: 4) {
                        Text("Iakadir")
                            .foregroundColor(.white)
                            .font(.largeTitle.bold())

                        Text("PRO")
                            .foregroundColor(Color("pastel_green"))
                            .font(.largeTitle.bold())
                    }
                }

                // MARK: - Features
                VStack(alignment: .leading, spacing: 18) {
                    FeatureRow(icon: "sparkles", text: "Access to all features")
                    FeatureRow(icon: "brain.head.profile", text: "Powered by ChatGPT-4")
                    FeatureRow(icon: "message", text: "Unlimited message chat")
                    FeatureRow(icon: "doc.text", text: "More details answers")
                }

                // MARK: - Plans
                VStack(spacing: 16) {

                    // Weekly
                    PlanCard(
                        title: "3 jours gratuits, puis",
                        price: "$5,99 / semaine, annulable facilement",
                        isSelected: selectedPlan == .weekly
                    )
                    .onTapGesture {
                        selectedPlan = .weekly
                    }

                    // Annual
                    ZStack(alignment: .topTrailing) {
                        PlanCard(
                            title: "Annuel",
                            price: "$39,99 / an",
                            isSelected: selectedPlan == .annual
                        )

                        Text("Économise 89%")
                            .font(.caption.bold())
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color("pastel_green"))
                            .foregroundColor(.black)
                            .clipShape(Capsule())
                            .offset(x: -16, y: -12)
                    }
                    .onTapGesture {
                        selectedPlan = .annual
                    }
                }

                // MARK: - Continue Button
                Button {
                    // TODO: Start purchase with StoreKit
                } label: {
                    Text("Continuer")
                        .font(.headline)
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color("pastel_green"))
                        .cornerRadius(30)
                }

                // MARK: - Footer
                HStack(spacing: 12) {
                    Text("Confidentialité")
                    Text("|")
                    Text("Conditions d’utilisation")
                }
                .font(.footnote)
                .foregroundColor(.gray)

                Spacer()
            }
            .padding()
            .padding(.top, 40)
        }.navigationBarBackButtonHidden(true)
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(Color("pastel_green"))
                .font(.title3)

            Text(text)
                .foregroundColor(.white)
                .font(.body)
        }
    }
}

struct PlanCard: View {
    let title: String
    let price: String
    let isSelected: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .foregroundColor(.gray)
                .font(.subheadline)

            Text(price)
                .foregroundColor(.white)
                .font(.headline)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    isSelected ? Color("pastel_green") : Color.white.opacity(0.1),
                    lineWidth: 2
                )
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.white.opacity(0.05))
                )
        )
    }
}

enum Plan {
    case weekly
    case annual
}


#Preview {
    ProSubscriptionView()
}
