import XCTest

final class ProvinceTests: AppTestCase {
    /// Searches without the Turkish letters, opens the province and waits for the live weather.
    func testSearchAndDetail() throws {
        waitFor(app.staticTexts["Provinces"])
        waitFor(app.buttons.containing(NSPredicate(format: "label CONTAINS 'Adana'")).firstMatch)
        sleep(1)
        try screenshot("provinces")

        let search = app.searchFields.firstMatch
        waitFor(search)
        search.tap()
        search.typeText("nevsehir")
        let row = app.buttons.containing(NSPredicate(format: "label CONTAINS 'Nevşehir'")).firstMatch
        waitFor(row)
        row.tap()
        waitFor(app.staticTexts["Cappadocia"])
        waitFor(app.links["Open-Meteo.com"], "No weather", timeout: 40)
        sleep(1)
        try screenshot("province")
    }

    func testQuiz() throws {
        app.tabBars.buttons["Quiz"].tap()
        for number in 1...10 {
            waitFor(app.staticTexts["Question \(number) of 10"])
            let choices = app.buttons.matching(identifier: "choice")
            XCTAssertEqual(choices.count, 4)
            choices.firstMatch.tap()
            if number == 1 {
                sleep(1)
                try screenshot("quiz")
            }
            app.buttons[number == 10 ? "Finish" : "Next"].tap()
        }
        waitFor(app.buttons["Play again"])
        XCTAssertTrue(app.staticTexts.containing(NSPredicate(format: "label ENDSWITH 'of 10 right'")).firstMatch.exists)
    }
}
