import Foundation
import SwiftUI

// MARK: - App Constants
enum AppConstants {
    // MARK: - API
    enum API {
        #if DEBUG
        static let baseURL = "http://192.168.112.22:8000/api/v1"
        #else
        static let baseURL = "https://api.beatthestock.com/api/v1"
        #endif

        static let timeout: TimeInterval = 30
        static let resourceTimeout: TimeInterval = 300
    }

    // MARK: - App Info
    enum App {
        static let name = "BeatTheStock"
        static let bundleIdentifier = "com.beatthestock.app"
        static let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0"
        static let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }

    // MARK: - Animation
    enum Animation {
        static let defaultDuration: Double = 0.3
        static let fastDuration: Double = 0.15
        static let slowDuration: Double = 0.5
        static let springResponse: Double = 0.35
        static let springDamping: Double = 0.7
    }

    // MARK: - Layout
    enum Layout {
        static let cornerRadius: CGFloat = 12
        static let smallCornerRadius: CGFloat = 8
        static let largeCornerRadius: CGFloat = 16

        static let padding: CGFloat = 16
        static let smallPadding: CGFloat = 8
        static let largePadding: CGFloat = 24

        static let iconSize: CGFloat = 24
        static let smallIconSize: CGFloat = 16
        static let largeIconSize: CGFloat = 32
    }

    // MARK: - Colors
    enum Colors {
        // Primary Colors
        static let primary = Color.blue
        static let secondary = Color.purple
        static let accent = Color.orange

        // System Colors
        static let success = Color.green
        static let warning = Color.orange
        static let error = Color.red
        static let info = Color.blue

        // Chart Colors
        static let profit = Color.green
        static let loss = Color.red
        static let neutral = Color.gray

        // Background Colors
        static let background = Color(UIColor.systemBackground)
        static let secondaryBackground = Color(UIColor.secondarySystemBackground)
        static let tertiaryBackground = Color(UIColor.tertiarySystemBackground)

        // Text Colors
        static let primaryText = Color.primary
        static let secondaryText = Color.secondary
        static let tertiaryText = Color(UIColor.tertiaryLabel)
    }

    // MARK: - Typography
    enum Typography {
        // Font Sizes
        static let largeTitle: CGFloat = 34
        static let title1: CGFloat = 28
        static let title2: CGFloat = 22
        static let title3: CGFloat = 20
        static let headline: CGFloat = 17
        static let body: CGFloat = 17
        static let callout: CGFloat = 16
        static let subheadline: CGFloat = 15
        static let footnote: CGFloat = 13
        static let caption1: CGFloat = 12
        static let caption2: CGFloat = 11
    }

    // MARK: - Game Settings
    enum Game {
        static let defaultBalance: Decimal = 10000
        static let defaultDuration: Int = 30 // days
        static let minInvestment: Decimal = 1
        static let maxInvestment: Decimal = 1000000
    }

    // MARK: - Cache
    enum Cache {
        static let stockDataTTL: TimeInterval = 60 // 1 minute
        static let portfolioTTL: TimeInterval = 30 // 30 seconds
        static let leaderboardTTL: TimeInterval = 300 // 5 minutes
    }

    // MARK: - Validation
    enum Validation {
        static let minUsernameLength = 3
        static let maxUsernameLength = 30
        static let minPasswordLength = 8
        static let maxPasswordLength = 128
        static let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
    }

    // MARK: - Error Messages
    enum ErrorMessages {
        static let networkError = String(localized: "Network connection error. Please check your internet connection.")
        static let serverError = String(localized: "Server error. Please try again later.")
        static let authenticationError = String(localized: "Authentication failed. Please log in again.")
        static let validationError = String(localized: "Please check your input and try again.")
        static let unknownError = String(localized: "An unknown error occurred. Please try again.")
    }

    // MARK: - Success Messages
    enum SuccessMessages {
        static let loginSuccess = String(localized: "Successfully logged in!")
        static let registrationSuccess = String(localized: "Account created successfully!")
        static let portfolioCreated = String(localized: "Portfolio created successfully!")
        static let tradePlaced = String(localized: "Trade placed successfully!")
    }

    // MARK: - UserDefaults Keys
    enum UserDefaultsKeys {
        static let hasSeenOnboarding = "hasSeenOnboarding"
        static let preferredCurrency = "preferredCurrency"
        static let notificationsEnabled = "notificationsEnabled"
        static let hapticFeedbackEnabled = "hapticFeedbackEnabled"
        static let isDarkMode = "isDarkMode"
    }

    // MARK: - Notification Names
    enum NotificationNames {
        static let userDidLogin = Notification.Name("userDidLogin")
        static let userDidLogout = Notification.Name("userDidLogout")
        static let portfolioDidUpdate = Notification.Name("portfolioDidUpdate")
        static let tradeDidExecute = Notification.Name("tradeDidExecute")
    }

    // MARK: - Stock Symbols
    enum Stocks {
        static let popular = ["AAPL", "GOOGL", "MSFT", "AMZN", "TSLA", "META", "NVDA", "AMD"]
        static let tech = ["AAPL", "GOOGL", "MSFT", "META", "NVDA", "AMD", "INTC", "IBM"]
        static let finance = ["JPM", "BAC", "WFC", "GS", "MS", "C", "V", "MA"]
    }
}

// MARK: - Date Formats
enum DateFormat {
    static let iso8601 = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
    static let shortDate = "MMM d, yyyy"
    static let longDate = "MMMM d, yyyy"
    static let time = "h:mm a"
    static let dateTime = "MMM d, yyyy 'at' h:mm a"
}

// MARK: - Number Formats
enum NumberFormat {
    static let currency = "currency"
    static let percentage = "percentage"
    static let decimal = "decimal"

    static func formatCurrency(_ value: Decimal, symbol: String = "$") -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = symbol
        formatter.maximumFractionDigits = 2
        return formatter.string(from: value as NSDecimalNumber) ?? "\(symbol)0.00"
    }

    static func formatPercentage(_ value: Double, decimals: Int = 2) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .percent
        formatter.minimumFractionDigits = decimals
        formatter.maximumFractionDigits = decimals
        return formatter.string(from: NSNumber(value: value)) ?? "0%"
    }

    static func formatDecimal(_ value: Decimal, decimals: Int = 2) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = decimals
        formatter.maximumFractionDigits = decimals
        return formatter.string(from: value as NSDecimalNumber) ?? "0"
    }
}
