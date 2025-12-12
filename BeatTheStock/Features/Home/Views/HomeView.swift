import SwiftUI

struct HomeView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var showingSearch = false
    @State private var recentSearches: [String] = []

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    headerSection
                    searchButton
                    recentSearchesSection
                    PopularStocksView()
                    Spacer(minLength: 40)
                    logoutButton
                }
                .padding()
            }
            .background(AppTokens.Colors.Semantic.bgPrimary)
            .navigationTitle("BeatTheStock")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showingSearch) {
                StockSearchView()
            }
            .onAppear {
                loadRecentSearches()
            }
        }
    }

    // MARK: - Components

    private var headerSection: some View {
        VStack(spacing: 12) {
            Image(systemName: "chart.line.uptrend.xyaxis")
                .font(.system(size: 50))
                .foregroundColor(AppTokens.Colors.Core.darkGreen)

            Text("Stock Market Analysis")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(AppTokens.Colors.Semantic.textPrimary)
        }
        .padding(.top, 20)
    }

    private var searchButton: some View {
        Button {
            showingSearch = true
        } label: {
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                Text("Search stocks...")
                    .foregroundColor(.gray)
                Spacer()
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)
        }
    }

    @ViewBuilder
    private var recentSearchesSection: some View {
        if !recentSearches.isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Recent Searches")
                        .font(.headline)
                    Spacer()
                    Button("Clear") {
                        clearRecentSearches()
                    }
                    .font(.caption)
                    .foregroundColor(.blue)
                }

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(recentSearches, id: \.self) { ticker in
                            recentSearchChip(ticker: ticker)
                        }
                    }
                }
            }
        }
    }

    private func recentSearchChip(ticker: String) -> some View {
        Button {
            print("Selected: \(ticker)")
        } label: {
            HStack(spacing: 4) {
                Text(ticker)
                    .font(.subheadline)
                    .fontWeight(.medium)
                Image(systemName: "chevron.right")
                    .font(.caption)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(.systemGray6))
            .cornerRadius(8)
        }
        .foregroundColor(.primary)
    }

    private var logoutButton: some View {
        AppButton(
            String(localized: "Logout"),
            variant: .critical,
            appearance: .outline,
            size: .large
        ) {
            handleLogout()
        }
    }

    // MARK: - Actions

    private func loadRecentSearches() {
        recentSearches = UserDefaultsManager.shared.recentSearches
    }

    private func clearRecentSearches() {
        UserDefaultsManager.shared.clearRecentSearches()
        loadRecentSearches()
    }

    private func handleLogout() {
        clearAuthenticationData()
        dismissView()
    }

    private func clearAuthenticationData() {
        KeychainManager.shared.clearAuthenticationData()
    }

    private func dismissView() {
        dismiss()
    }
}

// MARK: - Previews

#Preview {
    HomeView()
}
