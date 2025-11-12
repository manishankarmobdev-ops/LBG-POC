//
//  APIService.swift
//  LBG-POC
//
//  Created by Manishankar KP on 11/11/25.
//

import Foundation

protocol APIServiceProtocol {
    func fetchProducts() async throws -> [Product]
}

final class APIService: APIServiceProtocol {
    func fetchProducts() async throws -> [Product] {
        guard let url = URL(string: "https://dummyjson.com/products") else {
            throw URLError(.badURL)
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              200..<300 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }
        
        let decoded = try JSONDecoder().decode(ProductResponse.self, from: data)
        return decoded.products
    }
}
