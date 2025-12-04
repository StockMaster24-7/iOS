import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel: LoginViewModel
    @State private var showSignUp: Bool = false

    init(authenticationClient: AuthenticationClient) {
        _viewModel = StateObject(wrappedValue: LoginViewModel(authenticationClient: authenticationClient))
    }

    var body: some View {
        NavigationStack {
            loginContent
                .navigationDestination(isPresented: Binding(
                    get: { viewModel.state.isAuthenticated },
                    set: { _ in }
                )) {
                    HomeView()
                        .navigationBarBackButtonHidden(true)
                }
                .navigationDestination(isPresented: $showSignUp) {
                    SignUpView(authenticationClient: .live)
                        .navigationBarHidden(true)
                }
        }
    }

    private var loginContent: some View {
        ScrollView {
            VStack(spacing: AppTokens.Spacing.xxl) {
                topSpacer
                appHeader
                featureHighlight
                errorSection
                loginForm
                actionButtons
                bottomSpacer
                footerText
            }
            .padding(.horizontal, AppTokens.Spacing.xxl)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(AppTokens.Colors.Semantic.bgPrimary)
        .keyboardAdaptive()
    }

    // MARK: - Layout Elements

    private var topSpacer: some View {
        Spacer()
            .frame(height: AppTokens.Spacing.xl)
    }

    private var bottomSpacer: some View {
        Spacer()
    }

    // MARK: - Header Components

    private var appHeader: some View {
        HStack(spacing: AppTokens.Spacing.sm) {
            appIcon
            appTitle
        }
    }

    private var appIcon: some View {
        Image(systemName: "chart.line.uptrend.xyaxis")
            .font(.system(size: 24))
            .foregroundColor(AppTokens.Colors.Core.darkGreen)
    }

    private var appTitle: some View {
        Text(String(localized: "BeatTheStock"))
            .textStyle(AppText.h2)
            .foregroundColor(AppTokens.Colors.Semantic.textPrimary)
    }

    // MARK: - Feature Highlight

    private var featureHighlight: some View {
        HStack(spacing: AppTokens.Spacing.md) {
            featureIcon
            featureText
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, AppTokens.Spacing.lg)
        .padding(.horizontal, AppTokens.Spacing.xl)
        .background(featureBackground)
    }

    private var featureIcon: some View {
        Image(systemName: "chart.bar.fill")
            .font(.system(size: 20))
            .foregroundColor(AppTokens.Colors.Core.darkGreen)
    }

    private var featureText: some View {
        Text(String(localized: "Analyze charts with AI"))
            .textStyle(AppText.bodyMedium)
            .foregroundColor(AppTokens.Colors.Semantic.textPrimary)
    }

    private var featureBackground: some View {
        RoundedRectangle(cornerRadius: AppTokens.BorderRadius.xxl)
            .strokeBorder(
                AppTokens.Colors.Core.darkGreen.opacity(0.3),
                lineWidth: AppTokens.BorderWidth.medium
            )
            .background(
                RoundedRectangle(cornerRadius: AppTokens.BorderRadius.xxl)
                    .fill(AppTokens.Colors.Core.darkGreen.opacity(0.02))
            )
    }

    // MARK: - Error Section

    @ViewBuilder
    private var errorSection: some View {
        if let errorMessage = viewModel.state.errorMessage {
            errorBanner(message: errorMessage)
        }
    }

    private func errorBanner(message: String) -> some View {
        HStack(spacing: AppTokens.Spacing.sm) {
            errorIcon
            errorText(message)
            Spacer()
            dismissErrorButton
        }
        .padding(AppTokens.Spacing.lg)
        .background(errorBackground)
    }

    private var errorIcon: some View {
        Image(systemName: "exclamationmark.triangle.fill")
            .foregroundColor(AppTokens.Colors.Semantic.textCritical)
            .font(.system(size: 16))
    }

    private func errorText(_ message: String) -> some View {
        Text(message)
            .textStyle(AppText.bodySmall)
            .foregroundColor(AppTokens.Colors.Semantic.textCritical)
    }

    private var dismissErrorButton: some View {
        Button(action: {
            viewModel.send(.dismissError)
        }) {
            Image(systemName: "xmark.circle.fill")
                .foregroundColor(AppTokens.Colors.Semantic.textSecondary)
                .font(.system(size: 20))
        }
    }

    private var errorBackground: some View {
        RoundedRectangle(cornerRadius: AppTokens.BorderRadius.md)
            .fill(AppTokens.Colors.Semantic.bgCriticalSubtle)
    }

    // MARK: - Form Section

    private var loginForm: some View {
        VStack(spacing: AppTokens.Spacing.lg) {
            emailField
            passwordField
            forgotPasswordSection
        }
    }

    private var emailField: some View {
        AppTextField(
            title: String(localized: "Email"),
            placeholder: String(localized: "name@example.com"),
            text: Binding(
                get: { viewModel.state.email },
                set: { viewModel.send(.emailChanged($0)) }
            ),
            keyboardType: .email,
            leadingIcon: "envelope",
            autocapitalization: .never
        )
    }

    private var passwordField: some View {
        AppTextField(
            title: String(localized: "Password"),
            placeholder: String(localized: "Enter your password"),
            text: Binding(
                get: { viewModel.state.password },
                set: { viewModel.send(.passwordChanged($0)) }
            ),
            isSecure: true,
            leadingIcon: "lock",
            autocapitalization: .never
        )
    }

    private var forgotPasswordSection: some View {
        HStack {
            forgotPasswordButton
            Spacer()
        }
    }

    private var forgotPasswordButton: some View {
        Button(action: {
            viewModel.send(.forgotPasswordPressed)
        }) {
            Text(String(localized: "Forgot password?"))
                .textStyle(AppText.bodySmall)
                .foregroundColor(AppTokens.Colors.Semantic.textSecondary)
        }
        .disabled(viewModel.state.isLoading)
    }

    // MARK: - Action Buttons

    private var actionButtons: some View {
        VStack(spacing: AppTokens.Spacing.md) {
            loginButton
            createAccountButton
        }
        .padding(.top, AppTokens.Spacing.sm)
    }

    private var loginButton: some View {
        AppButton(
            String(localized: "Log In"),
            variant: .success,
            size: .large,
            isLoading: viewModel.state.isLoading,
            isDisabled: !viewModel.state.isFormValid
        ) {
            viewModel.send(.loginButtonPressed)
        }
    }

    private var createAccountButton: some View {
        AppButton(
            String(localized: "Create Account"),
            variant: .secondary,
            appearance: .ghost,
            size: .large,
            isDisabled: viewModel.state.isLoading
        ) {
            showSignUp = true
        }
    }

    // MARK: - Footer

    private var footerText: some View {
        Text(String(localized: "By continuing, you agree to Terms & Privacy."))
            .textStyle(AppText.caption)
            .foregroundColor(AppTokens.Colors.Semantic.textSecondary)
            .multilineTextAlignment(.center)
            .padding(.bottom, AppTokens.Spacing.xl)
    }
}

// MARK: - Previews

#Preview("Default") {
    LoginView(authenticationClient: .mock)
}

#Preview("With Error") {
    LoginView(authenticationClient: .mock)
}

#Preview("Loading") {
    LoginView(authenticationClient: .mock)
}
