import SwiftUI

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
