//
//  ContentView.swift
//  BeatTheStock
//
//  Created by Modestas Rimeikis on 26/10/2025.
//

import SwiftUI

struct ContentView: View {
    // MARK: - Development Flag
    // Set to true to bypass authentication and test stock features
    private let bypassAuth = true

    @State private var isAuthenticated = false
    @State private var showOnboarding = false

    var body: some View {
        Group {
            if bypassAuth {
                // Development mode - skip directly to HomeView
                HomeView()
            } else {
                // Production mode - normal auth flow
                if isAuthenticated {
                    if showOnboarding {
                        OnboardingView(isOnboardingComplete: $showOnboarding)
                    } else {
                        HomeView()
                    }
                } else {
                    LoginView(authenticationClient: .live)
                }
            }
        }
        .onAppear {
            checkAuthStatus()
        }
    }

    private func checkAuthStatus() {
        // Check if user has token
        if KeychainManager.shared.getToken() != nil {
            isAuthenticated = true
            showOnboarding = !UserDefaults.standard.bool(forKey: "hasCompletedOnboarding")
        }
    }
}

#Preview {
    ContentView()
}
