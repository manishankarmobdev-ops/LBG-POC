//
//  APIServiceTests.swift
//  LBG-POCTests
//
//  Created by Manishankar KP on 12/11/25.
//

import XCTest
@testable import LBG_POC

final class APIServiceTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testFetchProducts_Success() async throws {
            let apiService = MockAPIService(shouldFail: false)
            let products = try await apiService.fetchProducts()
            XCTAssertFalse(products.isEmpty)
        }

        func testFetchProducts_Failure() async {
            let apiService = MockAPIService(shouldFail: true)
            do {
                _ = try await apiService.fetchProducts()
                XCTFail("Expected failure")
            } catch {
                XCTAssertNotNil(error)
            }
    }

}
