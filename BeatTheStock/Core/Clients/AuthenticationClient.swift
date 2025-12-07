import Foundation

/// Client responsible for authentication operations
struct AuthenticationClient: Sendable {
    /// Login with email and password
    var login: @Sendable (_ email: String, _ password: String) async throws -> AuthToken

    /// Sign up with email and password
    var signUp: @Sendable (_ email: String, _ password: String) async throws -> AuthToken

    /// Reset password
    var resetPassword: @Sendable (_ email: String) async throws -> Void

    /// Logout current user
    var logout: @Sendable () async throws -> Void

    /// Validate if email format is correct
    var validateEmail: @Sendable (_ email: String) -> Bool
}

// MARK: - Live Implementation

extension AuthenticationClient {
    /// Live implementation that makes real network calls
    static let live = Self(
        login: { email, password in
            do {
                let request = LoginRequest(email: email, password: password)
                let response: LoginResponse = try await APIService.shared.request(
                    endpoint: "/auth/login",
                    method: .post,
                    body: request,
                    requiresAuth: false
                )

                // Save token to keychain
                KeychainManager.shared.saveToken(response.accessToken)

                // Return auth token
                return AuthToken(
                    accessToken: response.accessToken,
                    refreshToken: "", // Backend doesn't return refresh token yet
                    expiresAt: Date().addingTimeInterval(3600) // 1 hour expiry
                )
            } catch let error as APIError {
                throw mapAPIError(error)
            } catch {
                throw AuthenticationError.networkError
            }
        },
        signUp: { email, password in
            do {
                let request = RegisterRequest(
                    email: email,
                    password: password,
                    fullName: "User" // Default full name, can be updated later
                )
                let userResponse: UserResponse = try await APIService.shared.request(
                    endpoint: "/auth/register",
                    method: .post,
                    body: request,
                    requiresAuth: false
                )

                // After registration, automatically log in to get token
                let loginRequest = LoginRequest(email: email, password: password)
                let loginResponse: LoginResponse = try await APIService.shared.request(
                    endpoint: "/auth/login",
                    method: .post,
                    body: loginRequest,
                    requiresAuth: false
                )

                // Save token to keychain
                KeychainManager.shared.saveToken(loginResponse.accessToken)

                // Return auth token
                return AuthToken(
                    accessToken: loginResponse.accessToken,
                    refreshToken: "", // Backend doesn't return refresh token yet
                    expiresAt: Date().addingTimeInterval(3600) // 1 hour expiry
                )
            } catch let error as APIError {
                throw mapAPIError(error)
            } catch {
                throw AuthenticationError.networkError
            }
        },
        resetPassword: { email in
            // TODO: Replace with actual API endpoint
            try await Task.sleep(for: .seconds(1))
        },
        logout: {
            do {
                try await APIService.shared.requestVoid(
                    endpoint: "/auth/logout",
                    method: .post,
                    requiresAuth: true
                )
            } catch {
                // Always clear local tokens even if server request fails
            }

            // Clear tokens from keychain
            KeychainManager.shared.clearAuthenticationData()
        },
        validateEmail: { email in
            let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
            let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
            return emailPredicate.evaluate(with: email)
        }
    )
}

// MARK: - Mock/Preview Implementation

extension AuthenticationClient {
    /// Mock implementation for previews and testing
    static let mock = Self(
        login: { email, password in
            try await Task.sleep(for: .seconds(0.5))

            // Simulate failure for specific test case
            if email == "fail@test.com" {
                throw AuthenticationError.invalidCredentials
            }

            return AuthToken(
                accessToken: "mock_access_token",
                refreshToken: "mock_refresh_token",
                expiresAt: Date().addingTimeInterval(3600)
            )
        },
        signUp: { email, password in
            try await Task.sleep(for: .seconds(0.5))

            return AuthToken(
                accessToken: "mock_access_token",
                refreshToken: "mock_refresh_token",
                expiresAt: Date().addingTimeInterval(3600)
            )
        },
        resetPassword: { email in
            try await Task.sleep(for: .seconds(0.5))
        },
        logout: {
            try await Task.sleep(for: .seconds(0.2))
        },
        validateEmail: { email in
            let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
            let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
            return emailPredicate.evaluate(with: email)
        }
    )

    /// Failing mock for testing error states
    static let failing = Self(
        login: { _, _ in
            throw AuthenticationError.networkError
        },
        signUp: { _, _ in
            throw AuthenticationError.networkError
        },
        resetPassword: { _ in
            throw AuthenticationError.networkError
        },
        logout: {
            throw AuthenticationError.networkError
        },
        validateEmail: { _ in false }
    )

    // MARK: - Helper Functions

    /// Maps APIError to AuthenticationError
    private static func mapAPIError(_ error: APIError) -> AuthenticationError {
        switch error {
        case .unauthorized:
            return .invalidCredentials
        case .networkError:
            return .networkError
        case .serverError(let message):
            // Parse specific error messages from backend
            if message.lowercased().contains("incorrect email or password") {
                return .invalidCredentials
            } else if message.lowercased().contains("email already registered") {
                return .userAlreadyExists
            } else {
                return .unknown(message)
            }
        case .invalidURL, .invalidResponse, .noData:
            return .networkError
        case .decodingError(let decodingError):
            return .unknown("Failed to process server response: \(decodingError.localizedDescription)")
        }
    }
}

// MARK: - Supporting Types

/// Authentication token returned from login/signup
struct AuthToken: Codable, Sendable, Equatable {
    let accessToken: String
    let refreshToken: String
    let expiresAt: Date
}

/// Authentication-related errors
enum AuthenticationError: LocalizedError, Equatable {
    case invalidCredentials
    case networkError
    case invalidEmail
    case weakPassword
    case userAlreadyExists
    case unknown(String)

    var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return String(localized: "Invalid email or password")
        case .networkError:
            return String(localized: "Network error. Please try again.")
        case .invalidEmail:
            return String(localized: "Please enter a valid email address")
        case .weakPassword:
            return String(localized: "Password must be at least 8 characters")
        case .userAlreadyExists:
            return String(localized: "An account with this email already exists")
        case .unknown(let message):
            return message
        }
    }
}
