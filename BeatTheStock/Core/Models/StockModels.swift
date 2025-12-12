import Foundation

// MARK: - Stock Search Models

struct StockSearchResponse: Codable {
    let query: String
    let results: [StockSearchResult]
}

struct StockSearchResult: Codable, Identifiable {
    var id: String { ticker }
    let ticker: String
    let name: String
    let exchange: String
    let type: String
}

// MARK: - Stock Quote Models

struct StockQuote: Codable {
    let ticker: String
    let currentPrice: Double
    let previousClose: Double
    let openPrice: Double
    let dayHigh: Double
    let dayLow: Double
    let volume: Int
    let marketCap: Double?
    let peRatio: Double?
    let dividendYield: Double?
    let week52High: Double?
    let week52Low: Double?
    let change: Double
    let changePercent: Double
    let currency: String
    let lastUpdated: Date

    var isPositive: Bool {
        change >= 0
    }

    var formattedPrice: String {
        String(format: "$%.2f", currentPrice)
    }

    var formattedChange: String {
        String(format: "%+.2f (%.2f%%)", change, changePercent)
    }
}

struct BatchQuotesResponse: Codable {
    let quotes: [StockQuote]
    let failed: [String]
}

// MARK: - Company Info Models

struct CompanyInfo: Codable {
    let ticker: String
    let name: String
    let description: String?
    let sector: String?
    let industry: String?
    let website: String?
    let employees: Int?
    let ceo: String?
    let headquarters: String?
}

// MARK: - Stock Detail Models

struct StockDetail: Codable {
    let quote: StockQuote
    let company: CompanyInfo
}

// MARK: - Chart Data Models

struct ChartData: Codable {
    let ticker: String
    let timeframe: String
    let interval: String
    let data: [CandlestickData]
    let currency: String
}

struct CandlestickData: Codable, Identifiable {
    var id: Date { timestamp }
    let timestamp: Date
    let open: Double
    let high: Double
    let low: Double
    let close: Double
    let volume: Int

    var isGreen: Bool {
        close >= open
    }
}

// MARK: - Timeframe Enum

enum StockTimeframe: String, CaseIterable {
    case oneDay = "1d"
    case fiveDays = "5d"
    case oneMonth = "1m"
    case threeMonths = "3m"
    case sixMonths = "6m"
    case oneYear = "1y"
    case twoYears = "2y"
    case threeYears = "3y"
    case fiveYears = "5y"

    var displayName: String {
        switch self {
        case .oneDay: return "1D"
        case .fiveDays: return "5D"
        case .oneMonth: return "1M"
        case .threeMonths: return "3M"
        case .sixMonths: return "6M"
        case .oneYear: return "1Y"
        case .twoYears: return "2Y"
        case .threeYears: return "3Y"
        case .fiveYears: return "5Y"
        }
    }
}
