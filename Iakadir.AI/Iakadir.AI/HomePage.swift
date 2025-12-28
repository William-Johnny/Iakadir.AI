import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            HomeContent()
        }
    }
}

struct HomeContent: View {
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

                    // MARK: - Top Bar
                    HStack {
                        CircleButton(icon: "line.3.horizontal")

                        Spacer()

                        Text("Hello, Ethan 👋")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.subheadline)

                        Spacer()

                        ProBadge()
                    }

                    // MARK: - Title
                    Text("Qu’est-ce que tu\nveux faire ?")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.top, 8)

                    // MARK: - Action Cards
                    HStack(spacing: 16) {
                        BigActionCard(
                            title: "Résumer\nun son",
                            color: Color("pastel_green"),
                            icon: "brain.head.profile"
                        )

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

                            SmallActionCard(
                                title: "Générer une image",
                                color: Color("pastel_pink"),
                                icon: "photo"
                            )
                        }
                    }

                    // MARK: - History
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
                        HistoryRow(text: "Swift est un langage de programmat…", color: .green)
                        HistoryRow(text: "Dis-moi qui est Elvia Front, s’il te plaît…", color: .purple)
                        HistoryRow(text: "Un sanglier qui danse avec son père…", color: .pink)
                    }
                }
                .padding()
            }
        }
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

struct ChatView: View {
    @State private var messages: [ChatMessage] = []
    @State private var inputText = ""

    var body: some View {
        VStack {
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(messages) { message in
                            ChatBubble(message: message)
                        }
                    }
                    .padding()
                }
                .onChange(of: messages.count) {
                    proxy.scrollTo(messages.last?.id)
                }
            }

            // Input bar
            HStack {
                TextField("Écris un message…", text: $inputText)
                    .padding(12)
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(12)
                    .foregroundColor(.white)

                Button {
                    sendMessage()
                } label: {
                    Image(systemName: "paperplane.fill")
                        .foregroundColor(.black)
                        .padding(12)
                        .background(Color("pastel_green"))
                        .cornerRadius(12)
                }
            }
            .padding()
            .background(Color.black)
        }
        .navigationTitle("Parler à l’IA")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color.black)
    }

    func sendMessage() {
        guard !inputText.isEmpty else { return }

        let userMessage = ChatMessage(text: inputText, isUser: true)
        messages.append(userMessage)

        let prompt = inputText
        inputText = ""

        Task {
            let response = try await ChatGPTService.shared.send(userPrompt: prompt)
            messages.append(ChatMessage(text: response, isUser: false))
        }
    }
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
}

struct ChatBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack {
            if message.isUser { Spacer() }

            Text(message.text)
                .padding()
                .background(message.isUser ? Color.green : Color.white.opacity(0.15))
                .foregroundColor(message.isUser ? .black : .white)
                .cornerRadius(16)
                .frame(maxWidth: 260, alignment: message.isUser ? .trailing : .leading)

            if !message.isUser { Spacer() }
        }
        .id(message.id)
    }
}

import Foundation

final class ChatGPTService {
    static let shared = ChatGPTService()
    private init() {}

    private let apiKey = "9822ffbf40df43708aef24898df0de4e"
    private let baseURL = "https://api.aimlapi.com/v1/chat/completions"

    func send(userPrompt: String) async throws -> String {
            guard let url = URL(string: baseURL) else {
                throw URLError(.badURL)
            }

            let body: [String: Any] = [
                "model": "gpt-4o",
                "messages": [
                    ["role": "system", "content": "You are a chat bot."],
                    ["role": "user", "content": userPrompt]
                ],
                "temperature": 0.7,
                "max_tokens": 256
            ]

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, _) = try await URLSession.shared.data(for: request)
        let decoded = try JSONDecoder().decode(ChatCompletionResponse.self, from: data)

        return decoded.choices.first?.message.content ?? "No response"
        }
}

struct ChatCompletionResponse: Decodable {
    let choices: [Choice]

    struct Choice: Decodable {
        let message: Message
    }

    struct Message: Decodable {
        let content: String
    }
}


#Preview {
    HomeView()
}
