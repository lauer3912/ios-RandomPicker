import SwiftUI

struct HistoryView: View {
    @EnvironmentObject var settingsVM: SettingsViewModel
    @StateObject private var viewModel = HistoryViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                AdaptiveColors().background
                    .ignoresSafeArea()

                if viewModel.history.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "clock")
                            .font(.system(size: 60))
                            .foregroundColor(AdaptiveColors().textSecondary.opacity(0.5))

                        Text("No history yet")
                            .font(.headline)
                            .foregroundColor(AdaptiveColors().textSecondary)

                        Text("Your picks will appear here")
                            .font(.subheadline)
                            .foregroundColor(AdaptiveColors().textSecondary.opacity(0.7))
                    }
                } else {
                    List {
                        ForEach(viewModel.history) { item in
                            HistoryItemView(item: item)
                                .listRowBackground(AdaptiveColors().card)
                                .listRowSeparator(.hidden)
                        }
                        .onDelete(perform: viewModel.deleteItem)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("History")
            .toolbar {
                if !viewModel.history.isEmpty {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Clear All") {
                            viewModel.clearAll()
                        }
                        .foregroundColor(.red)
                    }
                }
            }
        }
    }
}

#Preview {
    HistoryView()
        .environmentObject(SettingsViewModel())
}