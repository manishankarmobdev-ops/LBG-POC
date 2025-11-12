//
//  ProductListViewModel.swift
//  LBG-POC
//
//  Created by Manishankar KP on 11/11/25.
//

import Foundation
@MainActor
final class ProductListViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let apiService: APIServiceProtocol

    init(apiService: APIServiceProtocol = APIService()) {
        self.apiService = apiService
    }

    func loadProducts() async {
        guard NetworkMonitor.shared.isConnected else {
                self.errorMessage = "No internet connection. Please try again later."
                return
            }
        
        isLoading = true
        errorMessage = nil
        
        if CommandLine.arguments.contains("--uitesting") {
                    // Load mock data for UI tests
                    products = [
                        Product(id: 1, title: "iPhone 9", description: "Test", price: 549, discountPercentage: nil, rating: nil, stock: nil, brand: "Apple", category: "smartphones", thumbnail: "", images: nil),
                        Product(id: 2, title: "iPhone 10", description: "Test", price: 549, discountPercentage: nil, rating: nil, stock: nil, brand: "Apple", category: "smartphones", thumbnail: "", images: nil),
                        Product(id: 3, title: "iPhone 11", description: "Test", price: 549, discountPercentage: nil, rating: nil, stock: nil, brand: "Apple", category: "smartphones", thumbnail: "", images: nil)
                    ]
            isLoading = false
                    return
                }
        
        do {
            let fetched = try await apiService.fetchProducts()
            products = fetched
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
