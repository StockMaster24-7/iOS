import Foundation

/// Client responsible for stock-related API operations
struct StockClient: Sendable {
    /// Search for stocks by ticker or company name
    var search: @Sendable (_ query: String) async throws -> StockSearchResponse

    /// Get complete stock details
    var getStockDetail: @Sendable (_ ticker: String) async throws -> StockDetail

    /// Get stock quote only
    var getQuote: @Sendable (_ ticker: String) async throws -> StockQuote

    /// Get quotes for multiple stocks in batch
    var getBatchQuotes: @Sendable (_ tickers: [String]) async throws -> BatchQuotesResponse

    /// Get chart data for a stock
    var getChartData: @Sendable (_ ticker: String, _ timeframe: StockTimeframe) async throws -> ChartData
}

// MARK: - Live Implementation

extension StockClient {
    /// Live implementation that makes real network calls
    static let live = Self(
        search: { query in
            let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
            let response: StockSearchResponse = try await APIService.shared.request(
                endpoint: "/stocks/search?q=\(encodedQuery)",
                method: .get,
                requiresAuth: false
            )
            return response
        },
        getStockDetail: { ticker in
            let response: StockDetail = try await APIService.shared.request(
                endpoint: "/stocks/\(ticker)",
                method: .get,
                requiresAuth: false
            )
            return response
        },
        getQuote: { ticker in
            let response: StockQuote = try await APIService.shared.request(
                endpoint: "/stocks/\(ticker)/quote",
                method: .get,
                requiresAuth: false
            )
            return response
        },
        getBatchQuotes: { tickers in
            let tickersParam = tickers.joined(separator: ",")
            let encodedTickers = tickersParam.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? tickersParam
            let response: BatchQuotesResponse = try await APIService.shared.request(
                endpoint: "/stocks/quotes/batch?tickers=\(encodedTickers)",
                method: .get,
                requiresAuth: false
            )
            return response
        },
        getChartData: { ticker, timeframe in
            let response: ChartData = try await APIService.shared.request(
                endpoint: "/stocks/\(ticker)/chart?timeframe=\(timeframe.rawValue)",
                method: .get,
                requiresAuth: false
            )
            return response
        }
    )
}

// MARK: - Mock Implementation

extension StockClient {
    /// Mock implementation for previews and testing
    static let mock = Self(
        search: { query in
            try await Task.sleep(for: .seconds(0.5))
            return StockSearchResponse(
                query: query,
                results: [
                    StockSearchResult(ticker: "AAPL", name: "Apple Inc.", exchange: "NASDAQ", type: "EQUITY"),
                    StockSearchResult(ticker: "MSFT", name: "Microsoft Corporation", exchange: "NASDAQ", type: "EQUITY")
                ]
            )
        },
        getStockDetail: { ticker in
            try await Task.sleep(for: .seconds(0.5))
            return StockDetail(
                quote: StockQuote(
                    ticker: ticker,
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
                ),
                company: CompanyInfo(
                    ticker: ticker,
                    name: "Apple Inc.",
                    description: "Apple Inc. designs, manufactures, and markets smartphones",
                    sector: "Technology",
                    industry: "Consumer Electronics",
                    website: "https://www.apple.com",
                    employees: 164000,
                    ceo: "Tim Cook",
                    headquarters: "Cupertino, CA"
                )
            )
        },
        getQuote: { ticker in
            try await Task.sleep(for: .seconds(0.3))
            return StockQuote(
                ticker: ticker,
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
        },
        getBatchQuotes: { tickers in
            try await Task.sleep(for: .seconds(0.5))
            let mockPrices: [String: Double] = [
                "AAPL": 175.50,
                "MSFT": 380.00,
                "GOOGL": 140.00,
                "TSLA": 245.00
            ]
            let quotes = tickers.map { ticker in
                StockQuote(
                    ticker: ticker,
                    currentPrice: mockPrices[ticker] ?? 100.00,
                    previousClose: (mockPrices[ticker] ?? 100.00) - 2.00,
                    openPrice: (mockPrices[ticker] ?? 100.00) - 1.00,
                    dayHigh: (mockPrices[ticker] ?? 100.00) + 3.00,
                    dayLow: (mockPrices[ticker] ?? 100.00) - 3.00,
                    volume: 50000000,
                    marketCap: 2800000000000,
                    peRatio: 28.5,
                    dividendYield: 0.52,
                    week52High: (mockPrices[ticker] ?? 100.00) + 50.00,
                    week52Low: (mockPrices[ticker] ?? 100.00) - 50.00,
                    change: 2.00,
                    changePercent: 1.15,
                    currency: "USD",
                    lastUpdated: Date()
                )
            }
            return BatchQuotesResponse(quotes: quotes, failed: [])
        },
        getChartData: { ticker, timeframe in
            try await Task.sleep(for: .seconds(0.5))
            let candlesticks = (0..<20).map { index in
                CandlestickData(
                    timestamp: Date().addingTimeInterval(TimeInterval(-index * 3600)),
                    open: 174.0 + Double.random(in: -2...2),
                    high: 176.0 + Double.random(in: -2...2),
                    low: 173.0 + Double.random(in: -2...2),
                    close: 175.0 + Double.random(in: -2...2),
                    volume: Int.random(in: 1000000...10000000)
                )
            }
            return ChartData(
                ticker: ticker,
                timeframe: timeframe.rawValue,
                interval: "5m",
                data: candlesticks,
                currency: "USD"
            )
        }
    )

    /// Failing mock for testing error states
    static let failing = Self(
        search: { _ in
            throw APIError.networkError(NSError(domain: "", code: -1))
        },
        getStockDetail: { _ in
            throw APIError.networkError(NSError(domain: "", code: -1))
        },
        getQuote: { _ in
            throw APIError.networkError(NSError(domain: "", code: -1))
        },
        getBatchQuotes: { _ in
            throw APIError.networkError(NSError(domain: "", code: -1))
        },
        getChartData: { _, _ in
            throw APIError.networkError(NSError(domain: "", code: -1))
        }
    )
}
