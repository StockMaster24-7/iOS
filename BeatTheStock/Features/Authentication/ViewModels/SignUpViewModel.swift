import SwiftUI
import Combine

@MainActor
final class SignUpViewModel: ObservableObject {
    // MARK: - State

    struct State: Equatable {
        var email: String = ""
        var password: String = ""
        var confirmPassword: String = ""
        var isPasswordVisible: Bool = false
        var isConfirmPasswordVisible: Bool = false
        var agreedToTerms: Bool = false
        var isLoading: Bool = false
        var errorMessage: String? = nil
        var isAuthenticated: Bool = false

        // Password validation states
        var hasMinimumLength: Bool {
            password.count >= 8
        }

        var hasUppercase: Bool {
            password.range(of: "[A-Z]", options: .regularExpression) != nil
        }

        var hasNumber: Bool {
            password.range(of: "[0-9]", options: .regularExpression) != nil
        }

        var isPasswordValid: Bool {
            hasMinimumLength && hasUppercase && hasNumber
        }

        var passwordsMatch: Bool {
            !password.isEmpty && !confirmPassword.isEmpty && password == confirmPassword
        }

        var passwordStrength: PasswordStrength {
            guard !password.isEmpty else { return .none }

            let validations = [hasMinimumLength, hasUppercase, hasNumber]
            let validCount = validations.filter { $0 }.count

            switch validCount {
            case 3: return .strong
            case 2: return .medium
            case 1: return .weak
            default: return .none
            }
        }

        var isFormValid: Bool {
            !email.isEmpty &&
            isPasswordValid &&
            passwordsMatch &&
            agreedToTerms
        }
    }

    enum PasswordStrength {
        case none
        case weak
        case medium
        case strong

        var text: String {
            switch self {
            case .none: ""
            case .weak: String(localized: "Weak password.")
            case .medium: String(localized: "Medium password.")
            case .strong: String(localized: "Strong password.")
            }
        }

        var color: Color {
            switch self {
            case .none: .gray
            case .weak: AppTokens.Colors.Semantic.textCritical
            case .medium: AppTokens.Colors.Semantic.textWarning
            case .strong: AppTokens.Colors.Core.darkGreen
            }
        }
    }

    // MARK: - Action

    enum Action {
        case emailChanged(String)
        case passwordChanged(String)
        case confirmPasswordChanged(String)
        case togglePasswordVisibility
        case toggleConfirmPasswordVisibility
        case toggleAgreedToTerms
        case signUpButtonPressed
        case signUpSucceeded(AuthToken)
        case signUpFailed(Error)
        case googleSignUpPressed
        case appleSignUpPressed
        case termsOfServicePressed
        case privacyPolicyPressed
        case loginPressed
        case backPressed
        case dismissError
    }

    // MARK: - Published State

    @Published private(set) var state: State

    // MARK: - Dependencies

    private let authenticationClient: AuthenticationClient

    // MARK: - Initialization

    init(
        initialState: State,
        authenticationClient: AuthenticationClient
    ) {
        self.state = initialState
        self.authenticationClient = authenticationClient
    }

    convenience init(authenticationClient: AuthenticationClient) {
        self.init(initialState: State(), authenticationClient: authenticationClient)
    }

    // MARK: - Action Handler

    func send(_ action: Action) {
        switch action {
        case .emailChanged(let email):
            state.email = email
            state.errorMessage = nil

        case .passwordChanged(let password):
            state.password = password
            state.errorMessage = nil

        case .confirmPasswordChanged(let confirmPassword):
            state.confirmPassword = confirmPassword
            state.errorMessage = nil

        case .togglePasswordVisibility:
            state.isPasswordVisible.toggle()

        case .toggleConfirmPasswordVisibility:
            state.isConfirmPasswordVisible.toggle()

        case .toggleAgreedToTerms:
            state.agreedToTerms.toggle()
            state.errorMessage = nil

        case .signUpButtonPressed:
            handleSignUp()

        case .signUpSucceeded(let token):
            state.isLoading = false
            state.errorMessage = nil
            state.isAuthenticated = true
            print("Sign up succeeded with token: \(token.accessToken)")

        case .signUpFailed(let error):
            state.isLoading = false
            state.errorMessage = error.localizedDescription

        case .googleSignUpPressed:
            handleGoogleSignUp()

        case .appleSignUpPressed:
            handleAppleSignUp()

        case .termsOfServicePressed:
            print("Terms of Service pressed")
            // TODO: Navigate to Terms of Service

        case .privacyPolicyPressed:
            print("Privacy Policy pressed")
            // TODO: Navigate to Privacy Policy

        case .loginPressed:
            print("Login pressed - navigate back")
            // Handled by view navigation

        case .backPressed:
            print("Back pressed")
            // Handled by view navigation

        case .dismissError:
            state.errorMessage = nil
        }
    }

    // MARK: - Private Handlers

    private func handleSignUp() {
        guard state.isFormValid else {
            if state.email.isEmpty {
                state.errorMessage = String(localized: "Please enter your email address")
            } else if !state.isPasswordValid {
                state.errorMessage = String(localized: "Password does not meet requirements")
            } else if !state.passwordsMatch {
                state.errorMessage = String(localized: "Passwords do not match")
            } else if !state.agreedToTerms {
                state.errorMessage = String(localized: "Please agree to Terms of Service and Privacy Policy")
            }
            return
        }

        guard authenticationClient.validateEmail(state.email) else {
            state.errorMessage = String(localized: "Please enter a valid email address")
            return
        }

        state.isLoading = true
        state.errorMessage = nil

        Task {
            do {
                let token = try await authenticationClient.signUp(
                    state.email,
                    state.password
                )
                send(.signUpSucceeded(token))
            } catch {
                send(.signUpFailed(error))
            }
        }
    }

    private func handleGoogleSignUp() {
        // TODO: Implement Google Sign Up
        print("Google sign up pressed")
        state.errorMessage = String(localized: "Google sign up coming soon")
    }

    private func handleAppleSignUp() {
        // TODO: Implement Apple Sign Up
        print("Apple sign up pressed")
        state.errorMessage = String(localized: "Apple sign up coming soon")
    }
}
