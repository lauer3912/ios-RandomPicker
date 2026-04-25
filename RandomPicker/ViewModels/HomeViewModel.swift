import Foundation
import SwiftUI
import AVFoundation

@MainActor
class HomeViewModel: ObservableObject {
    @Published var options: [Option] = []
    @Published var inputText: String = ""
    @Published var showResult: Bool = false
    @Published var selectedResult: String = ""
    @Published var isAnimating: Bool = false
    @Published var showMaxAlert: Bool = false

    private let historyKey = "RandomPicker_history"
    private var audioPlayer: AVAudioPlayer?

    let maxOptions = 20

    var canPick: Bool {
        options.count >= 2 && !isAnimating
    }

    var hintText: String {
        if options.isEmpty {
            return "Add at least 2 options to pick from"
        } else if options.count == 1 {
            return "Add one more option"
        }
        return "\(options.count) options ready"
    }

    // MARK: - Add Option
    func addOption() {
        let trimmed = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        if options.count >= maxOptions {
            showMaxAlert = true
            return
        }

        let option = Option(text: trimmed)
        options.append(option)
        inputText = ""
    }

    // MARK: - Remove Option
    func removeOption(at offsets: IndexSet) {
        options.remove(atOffsets: offsets)
    }

    // MARK: - Pick
    func pick(settings: AppSettings) {
        guard canPick else { return }

        isAnimating = true

        // Play sound if enabled
        if settings.soundEnabled {
            playSound()
        }

        // Perform haptic if enabled
        if settings.hapticEnabled {
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()
        }

        // Delay to show animation
        Task {
            let delay = settings.animationType == .slotMachine ? 2.5 : 3.5
            try? await Task.sleep(nanoseconds: UInt64(delay * 1_000_000_000))

            // Random selection
            let randomIndex = Int.random(in: 0..<options.count)
            selectedResult = options[randomIndex].text

            // Save to history
            saveToHistory(settings: settings)

            // Final haptic
            if settings.hapticEnabled {
                let generator = UINotificationFeedbackGenerator()
                generator.notificationOccurred(.success)
            }

            isAnimating = false
            showResult = true
        }
    }

    // MARK: - Dismiss Result
    func dismissResult() {
        showResult = false
        selectedResult = ""
    }

    // MARK: - Sound
    private func playSound() {
        // System sound for tick-tick-tick
        AudioServicesPlaySystemSound(1104)
    }

    // MARK: - History
    private func saveToHistory(settings: AppSettings) {
        var history = HistoryViewModel.loadHistory()
        let item = HistoryItem(
            options: options.map { $0.text },
            result: selectedResult,
            animationType: settings.animationType
        )
        history.insert(item, at: 0)

        // Keep only last 100 items
        if history.count > 100 {
            history = Array(history.prefix(100))
        }

        if let data = try? JSONEncoder().encode(history) {
            UserDefaults.standard.set(data, forKey: historyKey)
        }
    }
}