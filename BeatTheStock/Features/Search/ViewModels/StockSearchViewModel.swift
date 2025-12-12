import Foundation
import Combine

@MainActor
final class StockSearchViewModel: ObservableObject {
    @Published var searchQuery: String = ""
    @Published var searchResults: [StockSearchResult] = []
    @Published var recentSearches: [String] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let stockClient: StockClient
    private var searchTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()

    init(stockClient: StockClient = .live) {
        self.stockClient = stockClient
        loadRecentSearches()
        setupSearchDebounce()
    }

    // MARK: - Setup

    private func setupSearchDebounce() {
        $searchQuery
            .debounce(for: .milliseconds(300), scheduler: DispatchQueue.main)
            .removeDuplicates()
            .sink { [weak self] query in
                self?.performSearch(query: query)
            }
            .store(in: &cancellables)
    }

    // MARK: - Search

    private func performSearch(query: String) {
        // Cancel previous search
        searchTask?.cancel()

        guard !query.isEmpty else {
            searchResults = []
            return
        }

        guard query.count >= 1 else {
            return
        }

        searchTask = Task {
            isLoading = true
            errorMessage = nil

            do {
                let response = try await stockClient.search(query)
                if !Task.isCancelled {
                    searchResults = response.results
                }
            } catch {
                if !Task.isCancelled {
                    errorMessage = "Failed to search stocks"
                    searchResults = []
                }
            }

            isLoading = false
        }
    }

    // MARK: - Recent Searches

    func loadRecentSearches() {
        recentSearches = UserDefaultsManager.shared.recentSearches
    }

    func saveSearch(_ ticker: String) {
        UserDefaultsManager.shared.addRecentSearch(ticker)
        loadRecentSearches()
    }

    func clearRecentSearches() {
        UserDefaultsManager.shared.clearRecentSearches()
        loadRecentSearches()
    }

    // MARK: - Actions

    func selectStock(_ ticker: String) {
        saveSearch(ticker)
        searchQuery = ""
        searchResults = []
    }
}
