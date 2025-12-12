import Foundation

/// Manager for UserDefaults operations
final class UserDefaultsManager {
    static let shared = UserDefaultsManager()

    private let defaults = UserDefaults.standard

    private init() {}

    // MARK: - Keys

    private enum Keys {
        static let hasCompletedOnboarding = "hasCompletedOnboarding"
        static let preferredTimeframe = "preferredTimeframe"
        static let recentSearches = "recentSearches"
        static let favoriteStocks = "favoriteStocks"
    }

    // MARK: - Onboarding

    var hasCompletedOnboarding: Bool {
        get { defaults.bool(forKey: Keys.hasCompletedOnboarding) }
        set { defaults.set(newValue, forKey: Keys.hasCompletedOnboarding) }
    }

    // MARK: - Preferences

    var preferredTimeframe: String {
        get { defaults.string(forKey: Keys.preferredTimeframe) ?? "1d" }
        set { defaults.set(newValue, forKey: Keys.preferredTimeframe) }
    }

    // MARK: - Recent Searches

    func addRecentSearch(_ ticker: String) {
        var searches = recentSearches
        searches.removeAll { $0 == ticker }
        searches.insert(ticker, at: 0)
        if searches.count > 10 {
            searches = Array(searches.prefix(10))
        }
        defaults.set(searches, forKey: Keys.recentSearches)
    }

    var recentSearches: [String] {
        get { defaults.stringArray(forKey: Keys.recentSearches) ?? [] }
        set { defaults.set(newValue, forKey: Keys.recentSearches) }
    }

    func clearRecentSearches() {
        defaults.removeObject(forKey: Keys.recentSearches)
    }

    // MARK: - Favorites

    func addFavorite(_ ticker: String) {
        var favorites = favoriteStocks
        if !favorites.contains(ticker) {
            favorites.append(ticker)
            defaults.set(favorites, forKey: Keys.favoriteStocks)
        }
    }

    func removeFavorite(_ ticker: String) {
        var favorites = favoriteStocks
        favorites.removeAll { $0 == ticker }
        defaults.set(favorites, forKey: Keys.favoriteStocks)
    }

    func isFavorite(_ ticker: String) -> Bool {
        return favoriteStocks.contains(ticker)
    }

    var favoriteStocks: [String] {
        get { defaults.stringArray(forKey: Keys.favoriteStocks) ?? [] }
        set { defaults.set(newValue, forKey: Keys.favoriteStocks) }
    }

    // MARK: - Reset

    func resetAll() {
        let domain = Bundle.main.bundleIdentifier!
        defaults.removePersistentDomain(forName: domain)
        defaults.synchronize()
    }
}
