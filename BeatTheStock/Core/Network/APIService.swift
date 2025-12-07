import Foundation

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case patch = "PATCH"
    case delete = "DELETE"
}

enum APIError: Error {
    case invalidURL
    case networkError(Error)
    case invalidResponse
    case decodingError(Error)
    case unauthorized
    case serverError(String)
    case noData

    var localizedDescription: String {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        case .invalidResponse:
            return "Invalid response from server"
        case .decodingError(let error):
            return "Failed to decode response: \(error.localizedDescription)"
        case .unauthorized:
            return "Unauthorized access"
        case .serverError(let message):
            return "Server error: \(message)"
        case .noData:
            return "No data received from server"
        }
    }
}

final class APIService {
    static let shared = APIService()

    private let baseURL: String
    private let session: URLSession
    private let decoder: JSONDecoder
    private let encoder: JSONEncoder

    private init() {
        #if DEBUG
        self.baseURL = "http://172.20.10.6:8000/api/v1"
        #else
        self.baseURL = "https://api.beatthestock.com/api/v1" // Change for production
        #endif

        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 30
        configuration.timeoutIntervalForResource = 300
        self.session = URLSession(configuration: configuration)

        self.decoder = JSONDecoder()
        self.decoder.keyDecodingStrategy = .convertFromSnakeCase
        self.decoder.dateDecodingStrategy = .custom { decoder in
            let container = try decoder.singleValueContainer()
            let dateString = try container.decode(String.self)

            // Try ISO8601 with fractional seconds
            let iso8601Formatter = ISO8601DateFormatter()
            iso8601Formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
            if let date = iso8601Formatter.date(from: dateString) {
                return date
            }

            // Try ISO8601 without fractional seconds
            iso8601Formatter.formatOptions = [.withInternetDateTime]
            if let date = iso8601Formatter.date(from: dateString) {
                return date
            }

            // Try common date formats
            let formatters = [
                "yyyy-MM-dd'T'HH:mm:ss.SSSSSSZ",
                "yyyy-MM-dd'T'HH:mm:ss.SSSZ",
                "yyyy-MM-dd'T'HH:mm:ssZ",
                "yyyy-MM-dd'T'HH:mm:ss",
                "yyyy-MM-dd HH:mm:ss"
            ]

            let dateFormatter = DateFormatter()
            dateFormatter.locale = Locale(identifier: "en_US_POSIX")
            dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)

            for format in formatters {
                dateFormatter.dateFormat = format
                if let date = dateFormatter.date(from: dateString) {
                    return date
                }
            }

            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Cannot decode date from: \(dateString)"
            )
        }

        self.encoder = JSONEncoder()
        self.encoder.keyEncodingStrategy = .convertToSnakeCase
        self.encoder.dateEncodingStrategy = .iso8601
    }

    /// Generic request method that returns a decoded response
    func request<T: Decodable>(
        endpoint: String,
        method: HTTPMethod = .get,
        body: Encodable? = nil,
        requiresAuth: Bool = false
    ) async throws -> T {
        guard let url = URL(string: baseURL + endpoint) else {
            throw APIError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        // Add authentication token if required
        if requiresAuth {
            if let token = KeychainManager.shared.getToken() {
                request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
            } else {
                throw APIError.unauthorized
            }
        }

        // Add body if provided
        if let body = body {
            do {
                request.httpBody = try encoder.encode(body)
            } catch {
                throw APIError.decodingError(error)
            }
        }

        // Execute request
        do {
            let (data, response) = try await session.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else {
                throw APIError.invalidResponse
            }

            // Handle different HTTP status codes
            switch httpResponse.statusCode {
            case 200...299:
                // Success - decode and return
                do {
                    let decodedResponse = try decoder.decode(T.self, from: data)
                    return decodedResponse
                } catch {
                    throw APIError.decodingError(error)
                }

            case 401:
                throw APIError.unauthorized

            case 400...499:
                if let validationErrors = try? decoder.decode(ValidationErrorResponse.self, from: data) {
                    let errorMessages = validationErrors.detail.map { "\($0.loc.joined(separator: ".")): \($0.msg)" }.joined(separator: ", ")
                    throw APIError.serverError(errorMessages)
                } else if let errorMessage = try? decoder.decode(ErrorResponse.self, from: data) {
                    throw APIError.serverError(errorMessage.detail)
                }
                throw APIError.serverError("Client error: \(httpResponse.statusCode)")

            case 500...599:
                if let errorMessage = try? decoder.decode(ErrorResponse.self, from: data) {
                    throw APIError.serverError(errorMessage.detail)
                }
                throw APIError.serverError("Server error: \(httpResponse.statusCode)")

            default:
                throw APIError.invalidResponse
            }

        } catch let error as APIError {
            throw error
        } catch {
            throw APIError.networkError(error)
        }
    }

    /// Request method for endpoints that don't return data (e.g., DELETE)
    func requestVoid(
        endpoint: String,
        method: HTTPMethod = .get,
        body: Encodable? = nil,
        requiresAuth: Bool = false
    ) async throws {
        guard let url = URL(string: baseURL + endpoint) else {
            throw APIError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        if requiresAuth {
            if let token = KeychainManager.shared.getToken() {
                request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
            } else {
                throw APIError.unauthorized
            }
        }

        // Add body if provided
        if let body = body {
            do {
                request.httpBody = try encoder.encode(body)
            } catch {
                throw APIError.decodingError(error)
            }
        }

        // Execute request
        do {
            let (data, response) = try await session.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else {
                throw APIError.invalidResponse
            }

            // Handle different HTTP status codes
            switch httpResponse.statusCode {
            case 200...299:
                // Success
                return

            case 401:
                throw APIError.unauthorized

            case 400...499:
                // Client error - try validation error first, then simple error
                if let validationErrors = try? decoder.decode(ValidationErrorResponse.self, from: data) {
                    let errorMessages = validationErrors.detail.map { "\($0.loc.joined(separator: ".")): \($0.msg)" }.joined(separator: ", ")
                    throw APIError.serverError(errorMessages)
                } else if let errorMessage = try? decoder.decode(ErrorResponse.self, from: data) {
                    throw APIError.serverError(errorMessage.detail)
                }
                throw APIError.serverError("Client error: \(httpResponse.statusCode)")

            case 500...599:
                // Server error
                if let errorMessage = try? decoder.decode(ErrorResponse.self, from: data) {
                    throw APIError.serverError(errorMessage.detail)
                }
                throw APIError.serverError("Server error: \(httpResponse.statusCode)")

            default:
                throw APIError.invalidResponse
            }

        } catch let error as APIError {
            throw error
        } catch {
            throw APIError.networkError(error)
        }
    }
}

// MARK: - Error Response Models
private struct ErrorResponse: Decodable {
    let detail: String
}

private struct ValidationErrorResponse: Decodable {
    let detail: [ValidationError]
}

private struct ValidationError: Decodable {
    let loc: [String]
    let msg: String
    let type: String
}
