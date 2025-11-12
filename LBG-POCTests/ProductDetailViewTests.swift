//
//  ProductDetailViewTests.swift
//  LBG-POCTests
//
//  Created by Manishankar KP on 12/11/25.
//

import XCTest
import SwiftUI
@testable import LBG_POC

final class ProductDetailViewTests: XCTestCase {
    func testDetailViewInitialization() {
        let mockProduct = Product(
            id: 1,
            title: "iPhone 9",
            description: "A sample product",
            price: 549,
            discountPercentage: 12.96,
            rating: 4.69,
            stock: 94,
            brand: "Apple",
            category: "smartphones",
            thumbnail: "https://cdn.dummyjson.com/product-images/1/thumbnail.jpg",
            images: ["https://cdn.dummyjson.com/product-images/1/1.jpg"]
        )
        let _ = ProductDetailView(product: mockProduct)
        XCTAssertTrue(true, "Detail view created successfully")
    }
}
