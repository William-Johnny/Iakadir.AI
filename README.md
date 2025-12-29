# Iakadir.AI
Iakadir AI is a SwiftUI iOS application that allows users to interact with AI-powered features such as chat, summarization, and image generation.
It uses Supabase for authentication and backend services and integrates ChatGPT for AI interactions.

## ✨ Features

🔐 Authentication (Sign up / Login)

👤 User profile with name stored in Supabase

💬 Chat with AI (ChatGPT-powered)

⭐ PRO subscription paywall

## Tech Stack

- SwiftUI

- Supabase (Auth + Backend)

- ChatGPT API

## 📱 Screens

- Signup / Login

- Home

- AI Chat

- PRO Subscription Paywall

🧩 Project Structure

```
Iakadir_AI/
├── Iakadir_AI/
│    ├── Assets.xcassets
│    ├── colors.xcassets
│    ├── Iakadir_AIApp.swift
│    ├── Pages/
│        ├── LoginView.swift
│        ├── SignupView.swift
│        ├── HomeView.swift
│        ├── ProSubscriptionView.swift
│   
├── Iakadir.AI.xcodeproj
└── README.md
```

🔑 Authentication (Supabase)

Authentication is handled using Supabase Auth with email & password.

User metadata (e.g. full name) is stored in:

```
  user_metadata: {
    "full_name": "John"
  }
```

The name is retrieved using:

```
  supabase.auth.currentUser?.userMetadata["full_name"]
```

## 🔌 Supabase Setup

1. Create a project on https://supabase.com

2. Enable Email/Password Auth

3. (Optional for dev) Disable email confirmation

4. Add your keys in SupabaseClient.swift

```
  let supabase = SupabaseClient(
      supabaseURL: URL(string: "https://YOUR_PROJECT.supabase.co")!,
      supabaseKey: "YOUR_PUBLIC_ANON_KEY"
  )
```

## 🤖 ChatGPT Integration

The app connects to the ChatGPT API to handle AI conversations.

## 🚀 Getting Started
Requirements

Xcode 15+

iOS 17+

Supabase project

ChatGPT API key

Run locally

``
  git clone https://github.com/yourusername/iakadir-ai.git
  cd iakadir-ai
``

open Iakadir_AI.xcodeproj
