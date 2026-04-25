import Foundation

struct HistoryItem: Identifiable, Codable {
    let id: UUID
    let options: [String]
    let result: String
    let timestamp: Date
    let animationType: AppSettings.AnimationType

    init(options: [String], result: String, animationType: AppSettings.AnimationType) {
        self.id = UUID()
        self.options = options
        self.result = result
        self.timestamp = Date()
        self.animationType = animationType
    }

    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: timestamp)
    }
}