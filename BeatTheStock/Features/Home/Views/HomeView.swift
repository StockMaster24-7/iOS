import SwiftUI

struct HomeView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            ZStack {
                backgroundView
                contentView
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // MARK: - Main Layout

    private var backgroundView: some View {
        AppTokens.Colors.Semantic.bgPrimary
            .ignoresSafeArea()
    }

    private var contentView: some View {
        VStack(spacing: AppTokens.Spacing.xxl) {
            topSpacer
            successIcon
            welcomeSection
            bottomSpacer
            logoutButton
        }
        .padding(AppTokens.Spacing.xxl)
    }

    // MARK: - Layout Elements

    private var topSpacer: some View {
        Spacer()
    }

    private var bottomSpacer: some View {
        Spacer()
    }

    // MARK: - Success Icon

    private var successIcon: some View {
        Image(systemName: "chart.line.uptrend.xyaxis")
            .font(.system(size: 80))
            .foregroundColor(AppTokens.Colors.Core.darkGreen)
    }

    // MARK: - Welcome Section

    private var welcomeSection: some View {
        VStack(spacing: AppTokens.Spacing.md) {
            welcomeTitle
            welcomeSubtitle
        }
    }

    private var welcomeTitle: some View {
        Text(String(localized: "Welcome to BeatTheStock!"))
            .textStyle(AppText.h1)
            .foregroundColor(AppTokens.Colors.Semantic.textPrimary)
            .multilineTextAlignment(.center)
    }

    private var welcomeSubtitle: some View {
        Text(String(localized: "You're successfully logged in"))
            .textStyle(AppText.body)
            .foregroundColor(AppTokens.Colors.Semantic.textSecondary)
            .multilineTextAlignment(.center)
    }

    // MARK: - Action Buttons

    private var logoutButton: some View {
        AppButton(
            String(localized: "Logout"),
            variant: .critical,
            appearance: .outline,
            size: .large
        ) {
            handleLogout()
        }
        .padding(.bottom, AppTokens.Spacing.huge)
    }

    // MARK: - Actions

    private func handleLogout() {
        clearAuthenticationData()
        dismissView()
    }

    private func clearAuthenticationData() {
        KeychainManager.shared.clearAuthenticationData()
    }

    private func dismissView() {
        dismiss()
    }
}

// MARK: - Previews

#Preview {
    HomeView()
}
