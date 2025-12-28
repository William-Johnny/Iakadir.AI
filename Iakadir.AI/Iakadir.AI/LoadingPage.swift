//
//  ContentView.swift
//  Iakadir.AI
//
//  Created by William-John Guénon on 28/12/2025.
//

import SwiftUI

struct LoadingPageView: View {
    @State private var floatUp = false

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            Image("white_deco1")

            Circle()
                .fill(Color.green.opacity(0.4))
                .frame(width: 220, height: 220)
                .blur(radius: 80)

            VStack(spacing: 0) {
                HeadView()
                    .offset(y: floatUp ? -8 : 0)
                    .animation(
                        Animation.easeInOut(duration: 2)
                            .repeatForever(autoreverses: true),
                        value: floatUp
                    )

                Image("robot_body")
                    .resizable()
                    .frame(width: 71, height: 83)
            }
        }
        .onAppear {
            floatUp = true
        }
    }
}

struct HeadView: View {
    var body: some View {
        ZStack {
            Image("robot_head")
                .resizable()
                    .frame(width: 63, height: 50)
        }
    }
}

#Preview {
    LoadingPageView()
}
