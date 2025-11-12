//
//  ProductListViewModelTests.swift
//  LBG-POCTests
//
//  Created by Manishankar KP on 12/11/25.
//

import XCTest
@testable import LBG_POC

final class MockAPIService: APIServiceProtocol {
     var shouldFail: Bool

        init(shouldFail: Bool = false) {
            self.shouldFail = shouldFail
        }
    
    func fetchProducts() async throws -> [Product] {
        if shouldFail {
            throw URLError(.badServerResponse)
        } else {
            return [Product(id: 1, title: "iPhone 9", description: "Test", price: 549, discountPercentage: nil, rating: nil, stock: nil, brand: "Apple", category: "smartphones", thumbnail: "", images: nil)]
        }
    }
}

@MainActor
final class ProductListViewModelTests: XCTestCase {
    func testLoadProducts_Success() async {
        let mockService = MockAPIService()
        let viewModel = ProductListViewModel(apiService: mockService)

        await viewModel.loadProducts()

        XCTAssertEqual(viewModel.products.count, 1)
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }

    func testLoadProducts_Failure() async {
        let mockService = MockAPIService()
        mockService.shouldFail = true
        let viewModel = ProductListViewModel(apiService: mockService)

        await viewModel.loadProducts()

        XCTAssertTrue(viewModel.products.isEmpty)
        XCTAssertNotNil(viewModel.errorMessage)
    }
}
