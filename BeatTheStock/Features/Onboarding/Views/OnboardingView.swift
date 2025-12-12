import SwiftUI

struct OnboardingView: View {
    @State private var currentPage = 0
    @Binding var isOnboardingComplete: Bool

    private let pages: [OnboardingPage] = [
        OnboardingPage(
            icon: "chart.line.uptrend.xyaxis",
            title: "Real-Time Stock Data",
            description: "Access live stock prices and market data from thousands of companies"
        ),
        OnboardingPage(
            icon: "sparkle.magnifyingglass",
            title: "AI-Powered Analysis",
            description: "Get intelligent insights and pattern recognition for smarter trading decisions"
        ),
        OnboardingPage(
            icon: "chart.bar.fill",
            title: "Interactive Charts",
            description: "Visualize stock performance with beautiful, interactive candlestick charts"
        )
    ]

    var body: some View {
        ZStack {
            backgroundView
            contentView
        }
    }

    // MARK: - Components

    private var backgroundView: some View {
        AppTokens.Colors.Semantic.bgPrimary
            .ignoresSafeArea()
    }

    private var contentView: some View {
        VStack(spacing: 0) {
            Spacer()

            TabView(selection: $currentPage) {
                ForEach(0..<pages.count, id: \.self) { index in
                    OnboardingPageView(page: pages[index])
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            .frame(height: 500)

            Spacer()

            actionButtons
                .padding(.horizontal, AppTokens.Spacing.xl)
                .padding(.bottom, AppTokens.Spacing.xxl)
        }
    }

    private var actionButtons: some View {
        VStack(spacing: AppTokens.Spacing.md) {
            if currentPage == pages.count - 1 {
                getStartedButton
            } else {
                nextButton
                skipButton
            }
        }
    }

    private var nextButton: some View {
        AppButton(
            String(localized: "Next"),
            variant: .primary,
            appearance: .fill,
            size: .large
        ) {
            withAnimation {
                currentPage += 1
            }
        }
    }

    private var getStartedButton: some View {
        AppButton(
            String(localized: "Get Started"),
            variant: .primary,
            appearance: .fill,
            size: .large
        ) {
            completeOnboarding()
        }
    }

    private var skipButton: some View {
        AppButton(
            String(localized: "Skip"),
            variant: .secondary,
            appearance: .outline,
            size: .large
        ) {
            completeOnboarding()
        }
    }

    // MARK: - Actions

    private func completeOnboarding() {
        withAnimation {
            isOnboardingComplete = true
        }
        UserDefaults.standard.set(true, forKey: "hasCompletedOnboarding")
    }
}

// MARK: - Onboarding Page View

struct OnboardingPageView: View {
    let page: OnboardingPage

    var body: some View {
        VStack(spacing: AppTokens.Spacing.xl) {
            iconView
            textContent
        }
        .padding(AppTokens.Spacing.xl)
    }

    private var iconView: some View {
        Image(systemName: page.icon)
            .font(.system(size: 100))
            .foregroundColor(AppTokens.Colors.Core.darkGreen)
            .padding(.bottom, AppTokens.Spacing.lg)
    }

    private var textContent: some View {
        VStack(spacing: AppTokens.Spacing.md) {
            titleText
            descriptionText
        }
    }

    private var titleText: some View {
        Text(page.title)
            .textStyle(AppText.h2)
            .foregroundColor(AppTokens.Colors.Semantic.textPrimary)
            .multilineTextAlignment(.center)
    }

    private var descriptionText: some View {
        Text(page.description)
            .textStyle(AppText.body)
            .foregroundColor(AppTokens.Colors.Semantic.textSecondary)
            .multilineTextAlignment(.center)
            .fixedSize(horizontal: false, vertical: true)
    }
}

// MARK: - Onboarding Page Model

struct OnboardingPage {
    let icon: String
    let title: String
    let description: String
}

// MARK: - Previews

#Preview("Onboarding") {
    OnboardingView(isOnboardingComplete: .constant(false))
}

#Preview("Single Page") {
    OnboardingPageView(
        page: OnboardingPage(
            icon: "chart.line.uptrend.xyaxis",
            title: "Real-Time Stock Data",
            description: "Access live stock prices and market data"
        )
    )
}
