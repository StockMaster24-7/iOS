import SwiftUI

struct PopularStocksView: View {
    @State private var quotes: [String: StockQuote] = [:]
    @State private var failedTickers: [String] = []
    @State private var isLoading = false
    @State private var errorMessage: String?

    private let stockClient: StockClient

    private let popularTickers = ["AAPL", "MSFT", "GOOGL", "TSLA"]

    init(stockClient: StockClient = .live) {
        self.stockClient = stockClient
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Popular Stocks")
                .font(.headline)
                .padding(.horizontal)

            if isLoading && quotes.isEmpty {
                loadingView
            } else if let errorMessage = errorMessage, quotes.isEmpty {
                errorView(message: errorMessage)
            } else {
                stocksList
            }
        }
        .onAppear {
            loadQuotes()
        }
    }
    
    // MARK: - Components

    private var loadingView: some View {
        HStack {
            Spacer()
            ProgressView()
            Spacer()
        }
        .padding()
    }

    private func errorView(message: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: "exclamationmark.triangle")
                .font(.title2)
                .foregroundColor(.orange)
            Text(message)
                .font(.caption)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
            Button("Retry") {
                loadQuotes()
            }
            .font(.caption)
            .foregroundColor(.blue)
        }
        .frame(maxWidth: .infinity)
        .padding()
    }

    private var stocksList: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(popularTickers, id: \.self) { ticker in
                    if let quote = quotes[ticker] {
                        StockCardView(quote: quote)
                    } else if failedTickers.contains(ticker) {
                        errorCard(ticker: ticker)
                    } else {
                        placeholderCard(ticker: ticker)
                    }
                }
            }
            .padding(.horizontal)
        }
    }

    private func placeholderCard(ticker: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(ticker)
                .font(.headline)
            Text("Loading...")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(width: 140, height: 80)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }

    private func errorCard(ticker: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(ticker)
                .font(.headline)
            Image(systemName: "exclamationmark.circle")
                .font(.title3)
                .foregroundColor(.orange)
            Text("Failed")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(width: 140, height: 80)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }

    // MARK: - Actions

    private func loadQuotes() {
        isLoading = true
        errorMessage = nil
        Task {
            do {
                let response = try await stockClient.getBatchQuotes(popularTickers)
                await MainActor.run {
                    quotes.removeAll()
                    for quote in response.quotes {
                        quotes[quote.ticker] = quote
                    }
                    failedTickers = response.failed
                    isLoading = false

                    if response.quotes.isEmpty && !response.failed.isEmpty {
                        errorMessage = "Failed to load stock data. Please try again."
                    }
                }
            } catch {
                await MainActor.run {
                    isLoading = false
                    errorMessage = "Unable to load stocks. Please check your connection."
                    print("Failed to load batch quotes: \(error)")
                }
            }
        }
    }
}

// MARK: - Stock Card View

struct StockCardView: View {
    let quote: StockQuote

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(quote.ticker)
                .font(.headline)

            Text(quote.formattedPrice)
                .font(.title3)
                .fontWeight(.semibold)

            HStack(spacing: 4) {
                Image(systemName: quote.isPositive ? "arrow.up" : "arrow.down")
                    .font(.caption)
                Text(quote.formattedChange)
                    .font(.caption)
            }
            .foregroundColor(quote.isPositive ? .green : .red)
        }
        .frame(width: 140, height: 80)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

// MARK: - Preview

#Preview {
    PopularStocksView(stockClient: .mock)
}

#Preview("Card") {
    StockCardView(
        quote: StockQuote(
            ticker: "AAPL",
            currentPrice: 175.50,
            previousClose: 174.00,
            openPrice: 174.50,
            dayHigh: 176.00,
            dayLow: 174.00,
            volume: 50000000,
            marketCap: 2800000000000,
            peRatio: 28.5,
            dividendYield: 0.52,
            week52High: 198.23,
            week52Low: 124.17,
            change: 1.50,
            changePercent: 0.86,
            currency: "USD",
            lastUpdated: Date()
        )
    )
}
