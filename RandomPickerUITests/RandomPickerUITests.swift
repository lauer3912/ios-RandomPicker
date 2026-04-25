import XCTest

final class RandomPickerUITests: XCTestCase {

    var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    override func tearDownWithError() throws {
        app = nil
    }

    func testAddOption() throws {
        // Type an option
        let textField = app.textFields.firstMatch
        textField.tap()
        textField.typeText("Test Option")

        // Tap add button
        app.buttons["plus.circle.fill"].tap()

        // Verify option was added (text field should be empty)
        XCTAssertEqual(textField.value as? String, "")
    }

    func testNavigateToHistory() throws {
        // Tap History tab
        app.tabBars.buttons["History"].tap()

        // Verify we're on history screen
        XCTAssertTrue(app.navigationBars["History"].exists)
    }

    func testNavigateToSettings() throws {
        // Tap Settings tab
        app.tabBars.buttons["Settings"].tap()

        // Verify we're on settings screen
        XCTAssertTrue(app.navigationBars["Settings"].exists)
    }
}