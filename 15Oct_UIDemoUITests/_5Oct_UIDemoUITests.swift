//
//  _5Oct_UIDemoUITests.swift
//  15Oct_UIDemoUITests
//
//  Created by Irene Hofer on 15.10.26.
//

import XCTest

final class _5Oct_UIDemoUITests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    @MainActor
    func testExample() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launch()

        let pushButton = app.buttons["pushButton"]
        XCTAssertTrue(pushButton.exists)
        
        let popButton = app.buttons["popButton"]
        XCTAssertTrue(popButton.exists)
        
        let numberTextField = app.textFields["numberTextField"]
        XCTAssertTrue(numberTextField.exists)
        
        let resultLabel = app.staticTexts["resultLabel"]
        XCTAssertTrue(resultLabel.exists)
        
        numberTextField.tap()
        numberTextField.typeText("1234")
        
        pushButton.tap()
        popButton.tap()
        let result = resultLabel.label //text der drin steht
        XCTAssertEqual("1234", result)
    }

    @MainActor
    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
