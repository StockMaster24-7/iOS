import Foundation

/// Manager for in-memory and disk caching
final class CacheManager {
    static let shared = CacheManager()

    private let memoryCache = NSCache<NSString, AnyObject>()
    private let fileManager = FileManager.default
    private let cacheDirectory: URL

    private init() {
        // Set up cache directory
        let cachesDirectory = fileManager.urls(for: .cachesDirectory, in: .userDomainMask)[0]
        cacheDirectory = cachesDirectory.appendingPathComponent("BeatTheStock")

        // Create cache directory if needed
        try? fileManager.createDirectory(at: cacheDirectory, withIntermediateDirectories: true)

        // Configure memory cache
        memoryCache.countLimit = 100
        memoryCache.totalCostLimit = 1024 * 1024 * 50 // 50 MB
    }

    // MARK: - Memory Cache

    func set<T: Codable>(_ value: T, forKey key: String) {
        memoryCache.setObject(value as AnyObject, forKey: key as NSString)
    }

    func get<T: Codable>(forKey key: String) -> T? {
        return memoryCache.object(forKey: key as NSString) as? T
    }

    func remove(forKey key: String) {
        memoryCache.removeObject(forKey: key as NSString)
    }

    func clearMemoryCache() {
        memoryCache.removeAllObjects()
    }

    // MARK: - Disk Cache

    func saveToDisk<T: Codable>(_ value: T, forKey key: String) {
        let fileURL = cacheDirectory.appendingPathComponent(key)
        do {
            let data = try JSONEncoder().encode(value)
            try data.write(to: fileURL)
        } catch {
            print("Failed to save to disk: \(error)")
        }
    }

    func loadFromDisk<T: Codable>(forKey key: String) -> T? {
        let fileURL = cacheDirectory.appendingPathComponent(key)
        do {
            let data = try Data(contentsOf: fileURL)
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            return nil
        }
    }

    func removeFromDisk(forKey key: String) {
        let fileURL = cacheDirectory.appendingPathComponent(key)
        try? fileManager.removeItem(at: fileURL)
    }

    func clearDiskCache() {
        try? fileManager.removeItem(at: cacheDirectory)
        try? fileManager.createDirectory(at: cacheDirectory, withIntermediateDirectories: true)
    }

    // MARK: - Recent Searches

    func saveRecentSearch(_ ticker: String) {
        var recent = getRecentSearches()
        recent.removeAll { $0 == ticker }
        recent.insert(ticker, at: 0)
        if recent.count > 10 {
            recent = Array(recent.prefix(10))
        }
        UserDefaults.standard.set(recent, forKey: "recentSearches")
    }

    func getRecentSearches() -> [String] {
        return UserDefaults.standard.stringArray(forKey: "recentSearches") ?? []
    }

    func clearRecentSearches() {
        UserDefaults.standard.removeObject(forKey: "recentSearches")
    }
}
