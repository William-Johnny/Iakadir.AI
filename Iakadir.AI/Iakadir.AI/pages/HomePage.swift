import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            HomeContent()
        }
    }
}

struct HomeContent: View {
    let name = SupabaseAuthService.shared.currentUserName ?? ""
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.black, Color.black.opacity(0.85)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    HStack {
                        CircleButton(icon: "line.3.horizontal")

                        Spacer()

                        Text("Hello, \(name) 👋")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.subheadline)

                        Spacer()
                        
                        NavigationLink {
                            ProSubscriptionView()
                        } label: {
                            ProBadge()
                        }
                        
                    }

                    Text("Qu’est-ce que tu\nveux faire ?")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.top, 8)

                    HStack(spacing: 16) {
                        NavigationLink {
                            ProSubscriptionView()
                        } label: {
                            BigActionCard(
                                title: "Résumer\nun son",
                                color: Color("pastel_green"),
                                icon: "brain.head.profile"
                            )
                        }
                        
                        VStack(spacing: 16) {
                            NavigationLink {
                                ChatView()
                            } label: {
                                SmallActionCard(
                                    title: "Parler à l’IA",
                                    color: Color("pastel_purple"),
                                    icon: "message"
                                )
                            }
                            
                            NavigationLink {
                                ProSubscriptionView()
                            } label: {
                                SmallActionCard(
                                    title: "Générer une image",
                                    color: Color("pastel_pink"),
                                    icon: "photo"
                                )
                            }
                        }
                    }
                    HStack {
                        Text("Historique")
                            .foregroundColor(.white)
                            .font(.headline)

                        Spacer()

                        Text("Voir tout")
                            .foregroundColor(.white.opacity(0.5))
                            .font(.subheadline)
                    }

                    VStack(spacing: 12) {
                        HistoryRow(text: "Swift est un langage de programmat…", color: Color("pastel_green"))
                        HistoryRow(text: "Dis-moi qui est Elvia Front, s’il te plaît…", color: Color("pastel_purple"))
                        HistoryRow(text: "Un sanglier qui danse avec son père…", color: Color("pastel_pink"))
                    }
                }
                .padding()
            }
        }.navigationBarBackButtonHidden(true)
    }
}

struct CircleButton: View {
    let icon: String

    var body: some View {
        Circle()
            .fill(Color.white.opacity(0.1))
            .frame(width: 44, height: 44)
            .overlay(
                Image(systemName: icon)
                    .foregroundColor(.white)
            )
    }
}

struct ProBadge: View {
    var body: some View {
        HStack(spacing: 6) {
            Text("PRO")
                .font(.subheadline)
                .bold()
            Image(systemName: "sparkle")
        }
        .foregroundColor(.white)
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(
            Capsule()
                .stroke(Color.green, lineWidth: 1.5)
        )
    }
}

struct BigActionCard: View {
    let title: String
    let color: Color
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(){
                Circle()
                    .fill(Color.black.opacity(0.15))
                    .frame(width: 36, height: 36)
                    .overlay(
                        Image(systemName: icon)
                            .foregroundColor(.black)
                    )
                
                Spacer()
                
                Image(systemName: "arrow.up.right")
                    .foregroundColor(.black)
            }
            
            Spacer()

            Text(title)
                .font(.title2)
                .bold()
                .foregroundColor(.black)
        }
        .padding()
        .frame(width: 180, height: 220)
        .background(color)
        .cornerRadius(28)
    }
}

struct SmallActionCard: View {
    let title: String
    let color: Color
    let icon: String

    var body: some View {
        HStack {
            Circle()
                .fill(Color.black.opacity(0.15))
                .frame(width: 36, height: 36)
                .overlay(
                    Image(systemName: icon)
                        .foregroundColor(.black)
                )

            Text(title)
                .font(.headline)
                .foregroundColor(.black)

            Spacer()

            Image(systemName: "arrow.up.right")
                .foregroundColor(.black)
        }
        .padding()
        .frame(height: 96)
        .background(color)
        .cornerRadius(24)
    }
}

struct HistoryRow: View {
    let text: String
    let color: Color

    var body: some View {
        HStack {
            Circle()
                .fill(color)
                .frame(width: 36, height: 36)
                .overlay(
                    Image(systemName: "bubble.left")
                        .foregroundColor(.black)
                )

            Text(text)
                .foregroundColor(.white.opacity(0.85))
                .lineLimit(1)

            Spacer()

            Image(systemName: "ellipsis")
                .foregroundColor(.white.opacity(0.5))
        }
        .padding()
        .background(Color.white.opacity(0.08))
        .cornerRadius(20)
    }
}


#Preview {
    HomeView()
}
