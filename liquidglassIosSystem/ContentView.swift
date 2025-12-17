//
//  ContentView.swift
//  liquidglassIosSystem
//
//  Created by Cursor on 12/15/25.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("lg.isLoggedIn") private var isLoggedIn: Bool = true

    var body: some View {
        GlassContainer {
            Group {
                if isLoggedIn {
                    MainTabView(isLoggedIn: $isLoggedIn)
                        .transition(.opacity)
                } else {
                    LoginScreen(isLoggedIn: $isLoggedIn)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .animation(.spring(response: 0.5, dampingFraction: 0.85), value: isLoggedIn)
        }
    }
}

#Preview {
    ContentView()
}


