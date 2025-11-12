//
//  LBG_POCUITests.swift
//  LBG-POCUITests
//
//  Created by Manishankar KP on 12/11/25.
//

import XCTest

final class ProductListUITests: XCTestCase {
    var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments.append("--uitesting")
        app.launch()
    }

    func testProductListLoadsAndDisplaysCells() throws {
        // Wait for navigation title
        let navBar = app.navigationBars["Products"]
        XCTAssertTrue(navBar.waitForExistence(timeout: 5), "Products screen not shown")

        let productList = app.descendants(matching: .any)["ProductList"]
        print(app.debugDescription)
        XCTAssertTrue(productList.waitForExistence(timeout: 10), "Product list not found in hierarchy")

        let firstCell = app.cells.firstMatch
        XCTAssertTrue(firstCell.waitForExistence(timeout: 10), "Product cell not found")

        firstCell.tap()
        let backButton = app.navigationBars.buttons.firstMatch
        XCTAssertTrue(backButton.waitForExistence(timeout: 5), "Detail view not loaded")

        backButton.tap()
    }
}
