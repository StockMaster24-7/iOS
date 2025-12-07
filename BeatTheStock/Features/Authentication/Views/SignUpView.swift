import SwiftUI

struct SignUpView: View {
    @StateObject private var viewModel: SignUpViewModel
    @Environment(\.dismiss) private var dismiss

    init(authenticationClient: AuthenticationClient) {
        _viewModel = StateObject(wrappedValue: SignUpViewModel(authenticationClient: authenticationClient))
    }

    var body: some View {
        NavigationStack {
            signUpContent
                .navigationDestination(isPresented: Binding(
                    get: { viewModel.state.isAuthenticated },
                    set: { _ in }
                )) {
                    HomeView()
                        .navigationBarBackButtonHidden(true)
                }
        }
    }

    private var signUpContent: some View {
        ScrollView {
            VStack(spacing: AppTokens.Spacing.xxl) {
                topSpacer
                navigationBar
                headerSection
                errorSection
                VStack(spacing: AppTokens.Spacing.sm) {
                    signUpForm
                    termsSection
                }
                createAccountButton
                socialSignUpSection
                footerSection
                bottomSpacer
            }
            .padding(.horizontal, AppTokens.Spacing.xxl)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(AppTokens.Colors.Semantic.bgPrimary)
        .keyboardAdaptive()
    }

    // MARK: - Layout Elements

    private var topSpacer: some View {
        Spacer().frame(height: AppTokens.Spacing.md)
    }

    private var bottomSpacer: some View {
        Spacer().frame(height: AppTokens.Spacing.xl)
    }

    // MARK: - Navigation Bar

    private var navigationBar: some View {
        HStack(spacing: AppTokens.Spacing.sm) {
            backButton
            Spacer()
            appLogo
            appTitle
            Spacer()
                .frame(width: 40)
        }
    }

    private var backButton: some View {
        Button(action: {
            viewModel.send(.backPressed)
            dismiss()
        }) {
            Image(systemName: "arrow.left")
                .font(.system(size: 24))
                .foregroundColor(AppTokens.Colors.Semantic.textPrimary)
        }
    }

    private var appLogo: some View {
        Image(systemName: "chart.line.uptrend.xyaxis")
            .font(.system(size: 24))
            .foregroundColor(AppTokens.Colors.Core.darkGreen)
    }

    private var appTitle: some View {
        Text(String(localized: "BeatTheStock"))
            .textStyle(AppText.h3)
            .foregroundColor(AppTokens.Colors.Semantic.textPrimary)
    }

    // MARK: - Header Section

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: AppTokens.Spacing.sm) {
            headerTitle
            headerSubtitle
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var headerTitle: some View {
        Text(String(localized: "Create account"))
            .textStyle(AppText.h1)
            .foregroundColor(AppTokens.Colors.Semantic.textPrimary)
    }

    private var headerSubtitle: some View {
        Text(String(localized: "Sign up to continue."))
            .textStyle(AppText.body)
            .foregroundColor(AppTokens.Colors.Semantic.textSecondary)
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

    // MARK: - Sign Up Form

    private var signUpForm: some View {
        VStack(spacing: AppTokens.Spacing.lg) {
            emailSection
            passwordSection
            confirmPasswordSection
        }
    }

    // MARK: - Email Section

    private var emailSection: some View {
        VStack(alignment: .leading, spacing: AppTokens.Spacing.sm) {
            emailField
            emailHelperText
        }
    }

    private var emailField: some View {
        AppTextField(
            title: String(localized: "Email"),
            placeholder: String(localized: "alex.johnson@example.com"),
            text: Binding(
                get: { viewModel.state.email },
                set: { viewModel.send(.emailChanged($0)) }
            ),
            keyboardType: .email,
            leadingIcon: "envelope",
            autocapitalization: .never
        )
    }

    private var emailHelperText: some View {
        Text(String(localized: "We'll send confirmations to this address."))
            .textStyle(AppText.caption)
            .foregroundColor(AppTokens.Colors.Semantic.textSecondary)
    }

    // MARK: - Password Section

    private var passwordSection: some View {
        VStack(alignment: .leading, spacing: AppTokens.Spacing.sm) {
            passwordField
            passwordRequirements
            passwordStrengthText
        }
    }

    private var passwordField: some View {
        AppTextField(
            title: String(localized: "Password"),
            placeholder: String(localized: "MySecure1"),
            text: Binding(
                get: { viewModel.state.password },
                set: { viewModel.send(.passwordChanged($0)) }
            ),
            isSecure: true,
            leadingIcon: "lock",
            autocapitalization: .never
        )
    }

    private var passwordRequirements: some View {
        HStack(spacing: AppTokens.Spacing.sm) {
            passwordRequirementPill(
                text: String(localized: "Min 8 characters"),
                isValid: viewModel.state.hasMinimumLength
            )
            passwordRequirementPill(
                text: String(localized: "1 uppercase letter"),
                isValid: viewModel.state.hasUppercase
            )
            passwordRequirementPill(
                text: String(localized: "1 number"),
                isValid: viewModel.state.hasNumber
            )
        }
    }

    private func passwordRequirementPill(text: String, isValid: Bool) -> some View {
        Text(text)
            .textStyle(AppText.caption)
            .foregroundColor(.white)
            .padding(.horizontal, AppTokens.Spacing.md)
            .padding(.vertical, AppTokens.Spacing.sm)
            .background(
                Capsule()
                    .fill(isValid ? AppTokens.Colors.Core.darkGreen : AppTokens.Colors.Semantic.textSecondary.opacity(0.5))
            )
    }

    private var passwordStrengthText: some View {
        Text(viewModel.state.passwordStrength.text)
            .textStyle(AppText.caption)
            .foregroundColor(viewModel.state.passwordStrength.color)
    }

    // MARK: - Confirm Password Section

    private var confirmPasswordSection: some View {
        AppTextField(
            title: String(localized: "Confirm password"),
            placeholder: String(localized: "MySecure"),
            text: Binding(
                get: { viewModel.state.confirmPassword },
                set: { viewModel.send(.confirmPasswordChanged($0)) }
            ),
            isSecure: true,
            leadingIcon: "lock",
            autocapitalization: .never
        )
    }

    // MARK: - Terms Section

    private var termsSection: some View {
        HStack(alignment: .center, spacing: AppTokens.Spacing.xxs) {
            termsCheckbox

            termsText
                .frame(maxWidth: .infinity, alignment: .leading)
                .fixedSize(horizontal: false, vertical: true)
        }
        .contentShape(Rectangle())
        .onTapGesture {
            viewModel.send(.toggleAgreedToTerms)
        }
    }

    private var termsCheckbox: some View {
        Image(systemName: viewModel.state.agreedToTerms ? "checkmark.square.fill" : "square")
            .font(.system(size: 24))
            .foregroundColor(viewModel.state.agreedToTerms ? AppTokens.Colors.Core.blue : AppTokens.Colors.Semantic.textSecondary)
    }

    private var termsText: some View {
        Group {
            Text(makeTermsAttributedString())
                .textStyle(AppText.caption)
                .foregroundColor(AppTokens.Colors.Semantic.textPrimary)
                .multilineTextAlignment(.leading)
        }
        .onOpenURL { url in
            switch url.absoluteString {
            case "terms":
                viewModel.send(.termsOfServicePressed)
            case "privacy":
                viewModel.send(.privacyPolicyPressed)
            default: break
            }
        }
    }

    private func makeTermsAttributedString() -> AttributedString {
        var result = AttributedString("I agree to the ")

        var terms = AttributedString("Terms of Service")
        terms.link = URL(string: "terms")
        terms.foregroundColor = AppTokens.Colors.Core.blue
        result.append(terms)

        result.append(AttributedString(" and "))

        var privacy = AttributedString("Privacy Policy.")
        privacy.link = URL(string: "privacy")
        privacy.foregroundColor = AppTokens.Colors.Core.blue
        result.append(privacy)

        return result
    }

    // MARK: - Create Account Button

    private var createAccountButton: some View {
        AppButton(
            String(localized: "Create account"),
            variant: .primary,
            size: .large,
            isLoading: viewModel.state.isLoading,
            isDisabled: !viewModel.state.isFormValid
        ) {
            viewModel.send(.signUpButtonPressed)
        }
    }

    // MARK: - Social Sign Up Section

    private var socialSignUpSection: some View {
        VStack(spacing: AppTokens.Spacing.lg) {
            socialDivider
            socialButtons
        }
    }

    private var socialDivider: some View {
        HStack(spacing: AppTokens.Spacing.md) {
            dividerLine
            dividerText
            dividerLine
        }
    }

    private var dividerLine: some View {
        Rectangle()
            .fill(AppTokens.Colors.Semantic.borderSecondary)
            .frame(height: 1)
    }

    private var dividerText: some View {
        Text(String(localized: "or sign up with"))
            .textStyle(AppText.caption)
            .foregroundColor(AppTokens.Colors.Semantic.textSecondary)
    }

    private var socialButtons: some View {
        HStack(spacing: AppTokens.Spacing.md) {
            googleButton
            appleButton
        }
    }

    private var googleButton: some View {
        Button(action: {
            viewModel.send(.googleSignUpPressed)
        }) {
            HStack(spacing: AppTokens.Spacing.sm) {
                Image(systemName: "globe")
                    .font(.system(size: 20))
                Text(String(localized: "Google"))
                    .textStyle(AppText.bodyMedium)
            }
            .foregroundColor(AppTokens.Colors.Semantic.textPrimary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, AppTokens.Spacing.lg)
            .background(
                RoundedRectangle(cornerRadius: AppTokens.BorderRadius.xl)
                    .stroke(AppTokens.Colors.Semantic.borderSecondary, lineWidth: AppTokens.BorderWidth.medium)
            )
        }
        .disabled(viewModel.state.isLoading)
    }

    private var appleButton: some View {
        Button(action: {
            viewModel.send(.appleSignUpPressed)
        }) {
            HStack(spacing: AppTokens.Spacing.sm) {
                Image(systemName: "applelogo")
                    .font(.system(size: 20))
                Text(String(localized: "Apple"))
                    .textStyle(AppText.bodyMedium)
            }
            .foregroundColor(AppTokens.Colors.Semantic.textPrimary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, AppTokens.Spacing.lg)
            .background(
                RoundedRectangle(cornerRadius: AppTokens.BorderRadius.xl)
                    .stroke(AppTokens.Colors.Semantic.borderSecondary, lineWidth: AppTokens.BorderWidth.medium)
            )
        }
        .disabled(viewModel.state.isLoading)
    }

    // MARK: - Footer Section

    private var footerSection: some View {
        HStack(spacing: 4) {
            footerText
            loginLink
        }
    }

    private var footerText: some View {
        Text(String(localized: "Already have an account?"))
            .textStyle(AppText.body)
            .foregroundColor(AppTokens.Colors.Semantic.textSecondary)
    }

    private var loginLink: some View {
        Button(action: {
            viewModel.send(.loginPressed)
            dismiss()
        }) {
            Text(String(localized: "Login"))
                .textStyle(AppText.bodyMedium)
                .foregroundColor(AppTokens.Colors.Core.blue)
        }
    }
}

// MARK: - Previews

#Preview("Default") {
    SignUpView(authenticationClient: .mock)
}

#Preview("With Valid Password") {
    SignUpView(authenticationClient: .mock)
}

#Preview("Loading") {
    SignUpView(authenticationClient: .mock)
}
