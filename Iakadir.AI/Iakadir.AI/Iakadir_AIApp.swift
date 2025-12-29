//
//  Iakadir_AIApp.swift
//  Iakadir.AI
//
//  Created by William-John Guénon on 28/12/2025.
//

import SwiftUI

@main
struct Iakadir_AIApp: App {
    @State private var showHome = false

    var body: some Scene {
        WindowGroup {
            if showHome {
                NavigationStack {
                    SignupView()
                }
            } else {
                LoadingPageView()
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                            withAnimation(.easeInOut) {
                                showHome = true
                            }
                        }
                    }
            }
        }
    }
}
