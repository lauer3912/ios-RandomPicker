import XCTest
@testable import RandomPicker

final class RandomPickerTests: XCTestCase {

    func testOptionCreation() {
        let option = Option(text: "Test Option")
        XCTAssertEqual(option.text, "Test Option")
        XCTAssertNotNil(option.id)
    }

    func testHistoryItemCreation() {
        let item = HistoryItem(
            options: ["A", "B", "C"],
            result: "A",
            animationType: .slotMachine
        )
        XCTAssertEqual(item.options.count, 3)
        XCTAssertEqual(item.result, "A")
        XCTAssertEqual(item.animationType, .slotMachine)
    }

    func testAppSettingsDefaults() {
        let settings = AppSettings()
        XCTAssertEqual(settings.animationType, .slotMachine)
        XCTAssertEqual(settings.themeMode, .system)
        XCTAssertTrue(settings.soundEnabled)
        XCTAssertTrue(settings.hapticEnabled)
    }
}