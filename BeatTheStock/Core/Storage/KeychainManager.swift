import Foundation
import Security

final class KeychainManager {
    static let shared = KeychainManager()

    private let serviceName = "com.beatthestock.app"

    private init() {}

    // MARK: - Public Methods

    /// Save data to keychain
    @discardableResult
    func save(_ data: Data, for key: String) -> Bool {
        // Delete any existing item
        delete(key)

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: serviceName,
            kSecAttrAccount as String: key,
            kSecValueData as String: data,
            kSecAttrAccessible as String: kSecAttrAccessibleWhenUnlockedThisDeviceOnly
        ]

        let status = SecItemAdd(query as CFDictionary, nil)
        return status == errSecSuccess
    }

    /// Save string to keychain
    @discardableResult
    func save(_ string: String, for key: String) -> Bool {
        guard let data = string.data(using: .utf8) else {
            return false
        }
        return save(data, for: key)
    }

    /// Get data from keychain
    func get(_ key: String) -> Data? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: serviceName,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        guard status == errSecSuccess,
              let data = result as? Data else {
            return nil
        }

        return data
    }

    /// Get string from keychain
    func getString(_ key: String) -> String? {
        guard let data = get(key) else {
            return nil
        }
        return String(data: data, encoding: .utf8)
    }

    /// Delete item from keychain
    @discardableResult
    func delete(_ key: String) -> Bool {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: serviceName,
            kSecAttrAccount as String: key
        ]

        let status = SecItemDelete(query as CFDictionary)
        return status == errSecSuccess || status == errSecItemNotFound
    }

    /// Delete all items from keychain
    @discardableResult
    func deleteAll() -> Bool {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: serviceName
        ]

        let status = SecItemDelete(query as CFDictionary)
        return status == errSecSuccess || status == errSecItemNotFound
    }

    // MARK: - Convenience Methods for Authentication

    /// Save authentication token
    @discardableResult
    func saveToken(_ token: String) -> Bool {
        return save(token, for: KeychainKeys.authToken)
    }

    /// Get authentication token
    func getToken() -> String? {
        return getString(KeychainKeys.authToken)
    }

    /// Delete authentication token
    @discardableResult
    func deleteToken() -> Bool {
        return delete(KeychainKeys.authToken)
    }

    /// Save refresh token
    @discardableResult
    func saveRefreshToken(_ token: String) -> Bool {
        return save(token, for: KeychainKeys.refreshToken)
    }

    /// Get refresh token
    func getRefreshToken() -> String? {
        return getString(KeychainKeys.refreshToken)
    }

    /// Delete refresh token
    @discardableResult
    func deleteRefreshToken() -> Bool {
        return delete(KeychainKeys.refreshToken)
    }

    /// Save user ID
    @discardableResult
    func saveUserID(_ userID: String) -> Bool {
        return save(userID, for: KeychainKeys.userID)
    }

    /// Get user ID
    func getUserID() -> String? {
        return getString(KeychainKeys.userID)
    }

    /// Delete user ID
    @discardableResult
    func deleteUserID() -> Bool {
        return delete(KeychainKeys.userID)
    }

    /// Clear all authentication data
    func clearAuthenticationData() {
        deleteToken()
        deleteRefreshToken()
        deleteUserID()
    }
}

// MARK: - Keychain Keys
private enum KeychainKeys {
    static let authToken = "authToken"
    static let refreshToken = "refreshToken"
    static let userID = "userID"
}
