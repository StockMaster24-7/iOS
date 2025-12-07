import SwiftUI
import Combine

@MainActor
final class LoginViewModel: ObservableObject {
    // MARK: - State

    struct State: Equatable {
        var email: String = ""
        var password: String = ""
        var isPasswordVisible: Bool = false
        var isLoading: Bool = false
        var errorMessage: String? = nil
        var isAuthenticated: Bool = false

        var isFormValid: Bool {
            !email.isEmpty && !password.isEmpty
        }
    }

    // MARK: - Action

    enum Action {
        case emailChanged(String)
        case passwordChanged(String)
        case togglePasswordVisibility
        case loginButtonPressed
        case loginSucceeded(AuthToken)
        case loginFailed(Error)
        case forgotPasswordPressed
        case createAccountPressed
        case dismissError
    }

    // MARK: - Published State

    @Published private(set) var state: State

    // MARK: - Dependencies

    private let authenticationClient: AuthenticationClient

    // MARK: - Initialization

    init(
        initialState: State = State(),
        authenticationClient: AuthenticationClient
    ) {
        self.state = initialState
        self.authenticationClient = authenticationClient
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

        case .togglePasswordVisibility:
            state.isPasswordVisible.toggle()

        case .loginButtonPressed:
            handleLogin()

        case .loginSucceeded(let token):
            state.isLoading = false
            state.errorMessage = nil
            state.isAuthenticated = true
            print("Login succeeded with token: \(token.accessToken)")

        case .loginFailed(let error):
            state.isLoading = false
            state.errorMessage = error.localizedDescription

        case .forgotPasswordPressed:
            handleForgotPassword()

        case .createAccountPressed:
            // TODO: Navigate to sign up screen
            print("Create account pressed")

        case .dismissError:
            state.errorMessage = nil
        }
    }

    // MARK: - Private Handlers

    private func handleLogin() {
        guard state.isFormValid else {
            state.errorMessage = String(localized: "Please fill in all fields")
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
                let token = try await authenticationClient.login(
                    state.email,
                    state.password
                )
                send(.loginSucceeded(token))
            } catch {
                send(.loginFailed(error))
            }
        }
    }

    private func handleForgotPassword() {
        guard !state.email.isEmpty else {
            state.errorMessage = String(localized: "Please enter your email address")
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
                try await authenticationClient.resetPassword(state.email)
                state.isLoading = false
                state.errorMessage = String(localized: "Password reset email sent. Please check your inbox.")
            } catch {
                state.isLoading = false
                state.errorMessage = error.localizedDescription
            }
        }
    }
}
