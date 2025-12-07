import Foundation

// MARK: - Login Request/Response

struct LoginRequest: Codable {
    let email: String
    let password: String
}

struct LoginResponse: Codable {
    let accessToken: String
    let tokenType: String
}

// MARK: - Register Request/Response

struct RegisterRequest: Codable {
    let email: String
    let password: String
    let fullName: String
}

struct UserResponse: Codable {
    let userId: String
    let email: String
    let fullName: String
    let isActive: Bool
    let isVerified: Bool
    let createdAt: Date
}

// MARK: - Error Response

struct APIErrorResponse: Codable {
    let detail: String
}
