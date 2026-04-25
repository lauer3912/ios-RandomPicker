import Foundation

@MainActor
class HistoryViewModel: ObservableObject {
    @Published var history: [HistoryItem] = []

    private let historyKey = "RandomPicker_history"

    init() {
        history = Self.loadHistory()
    }

    static func loadHistory() -> [HistoryItem] {
        guard let data = UserDefaults.standard.data(forKey: "RandomPicker_history"),
              let history = try? JSONDecoder().decode([HistoryItem].self, from: data) else {
            return []
        }
        return history
    }

    func deleteItem(at offsets: IndexSet) {
        history.remove(atOffsets: offsets)
        save()
    }

    func clearAll() {
        history.removeAll()
        save()
    }

    private func save() {
        if let data = try? JSONEncoder().encode(history) {
            UserDefaults.standard.set(data, forKey: historyKey)
        }
    }
}