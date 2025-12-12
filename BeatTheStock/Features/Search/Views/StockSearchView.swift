import SwiftUI

struct StockSearchView: View {
    @StateObject private var viewModel = StockSearchViewModel()
    @State private var selectedTicker: String?
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                searchBar
                contentView
            }
            .navigationTitle("Search Stocks")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }

    // MARK: - Components

    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            TextField("Search ticker or company", text: $viewModel.searchQuery)
                .textFieldStyle(.plain)
                .autocapitalization(.allCharacters)
            if !viewModel.searchQuery.isEmpty {
                Button {
                    viewModel.searchQuery = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
        .padding()
    }

    @ViewBuilder
    private var contentView: some View {
        if viewModel.isLoading {
            loadingView
        } else if !viewModel.searchQuery.isEmpty {
            searchResultsList
        } else {
            recentSearchesView
        }
    }

    private var loadingView: some View {
        VStack {
            Spacer()
            ProgressView()
            Text("Searching...")
                .foregroundColor(.gray)
                .padding(.top, 8)
            Spacer()
        }
    }

    private var searchResultsList: some View {
        List(viewModel.searchResults) { result in
            Button {
                viewModel.selectStock(result.ticker)
                selectedTicker = result.ticker
            } label: {
                VStack(alignment: .leading, spacing: 4) {
                    Text(result.ticker)
                        .font(.headline)
                    Text(result.name)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.vertical, 4)
            }
        }
        .listStyle(.plain)
    }

    private var recentSearchesView: some View {
        List {
            if !viewModel.recentSearches.isEmpty {
                Section {
                    ForEach(viewModel.recentSearches, id: \.self) { ticker in
                        Button {
                            viewModel.selectStock(ticker)
                            selectedTicker = ticker
                        } label: {
                            HStack {
                                Image(systemName: "clock")
                                    .foregroundColor(.gray)
                                Text(ticker)
                                Spacer()
                            }
                        }
                    }
                    Button("Clear Recent") {
                        viewModel.clearRecentSearches()
                    }
                    .foregroundColor(.red)
                } header: {
                    Text("Recent Searches")
                }
            }

            Section {
                popularStocksList
            } header: {
                Text("Popular Stocks")
            }
        }
        .listStyle(.insetGrouped)
    }

    private var popularStocksList: some View {
        ForEach(popularStocks, id: \.ticker) { stock in
            Button {
                viewModel.selectStock(stock.ticker)
                selectedTicker = stock.ticker
            } label: {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(stock.ticker)
                            .font(.headline)
                        Text(stock.name)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
        }
    }

    // MARK: - Data

    private let popularStocks = [
        StockSearchResult(ticker: "AAPL", name: "Apple Inc.", exchange: "NASDAQ", type: "EQUITY"),
        StockSearchResult(ticker: "MSFT", name: "Microsoft Corporation", exchange: "NASDAQ", type: "EQUITY"),
        StockSearchResult(ticker: "GOOGL", name: "Alphabet Inc.", exchange: "NASDAQ", type: "EQUITY"),
        StockSearchResult(ticker: "AMZN", name: "Amazon.com Inc.", exchange: "NASDAQ", type: "EQUITY"),
        StockSearchResult(ticker: "TSLA", name: "Tesla Inc.", exchange: "NASDAQ", type: "EQUITY"),
        StockSearchResult(ticker: "META", name: "Meta Platforms Inc.", exchange: "NASDAQ", type: "EQUITY"),
        StockSearchResult(ticker: "NVDA", name: "NVIDIA Corporation", exchange: "NASDAQ", type: "EQUITY")
    ]
}

// MARK: - Preview

#Preview {
    StockSearchView()
}
