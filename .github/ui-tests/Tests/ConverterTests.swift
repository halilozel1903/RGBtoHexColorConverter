import XCTest

final class ConverterTests: AppTestCase {
    private func enter(_ hex: String) {
        let field = app.textFields["hex"]
        waitFor(field)
        field.tap()
        field.typeText(String(repeating: XCUIKeyboardKey.delete.rawValue, count: 9) + hex + "\n")
    }

    func testConvertsHexToRGB() throws {
        waitFor(app.staticTexts["#FFD700"])
        XCTAssertEqual(app.staticTexts["Green value"].label, "215")

        enter("#1E90FF")
        waitFor(app.staticTexts["#1E90FF"])
        XCTAssertEqual(app.staticTexts["Red value"].label, "30")
        XCTAssertEqual(app.staticTexts["Green value"].label, "144")
        XCTAssertEqual(app.staticTexts["Blue value"].label, "255")
        sleep(1)
        try screenshot("converter")

        enter("#12345")
        waitFor(app.staticTexts["Write 3, 6 or 8 digits from 0 to F."])
    }

    func testConvertsRGBToHex() {
        waitFor(app.staticTexts["#FFD700"])
        app.sliders["Green"].adjust(toNormalizedSliderPosition: 0)
        XCTAssertEqual(app.staticTexts["result"].label, "#FF0000")
    }
}
