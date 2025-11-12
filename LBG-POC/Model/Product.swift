//
//  Product.swift
//  LBG-POC
//
//  Created by Manishankar KP on 11/11/25.
//

struct ProductResponse: Codable {
    let products: [Product]
}

struct Product: Identifiable, Codable {
    let id: Int
    let title: String
    let description: String
    let price: Double
    let discountPercentage: Double?
    let rating: Double?
    let stock: Int?
    let brand: String?
    let category: String
    let thumbnail: String
    let images: [String]?
}
