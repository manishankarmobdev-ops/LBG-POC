//
//  ProductListView.swift
//  LBG-POC
//
//  Created by Manishankar KP on 12/11/25.
//

import SwiftUI

struct ProductListView: View {
        @StateObject private var viewModel = ProductListViewModel()

            var body: some View {
                NavigationStack {
                    Group {
                        if viewModel.isLoading {
                            ProgressView("Loading products...")
                        } else if let error = viewModel.errorMessage {
                            VStack {
                                Text("Error: \(error)")
                                    .foregroundColor(.red)
                                Button("Retry") {
                                    Task { await viewModel.loadProducts() }
                                }
                                .buttonStyle(.borderedProminent)
                                .padding()
                            }
                        } else {
                            List(viewModel.products) { product in
                                NavigationLink(destination: ProductDetailView(product: product)) {
                                    HStack {
                                        AsyncImage(url: URL(string: product.thumbnail)) { image in
                                            image.resizable()
                                        } placeholder: {
                                            ProgressView()
                                        }
                                        .frame(width: 60, height: 60)
                                        .clipShape(RoundedRectangle(cornerRadius: 8))

                                        VStack(alignment: .leading) {
                                            Text(product.title)
                                                .font(.headline)
                                            Text(product.brand ?? product.category)
                                                .font(.subheadline)
                                                .foregroundColor(.secondary)
                                        }
                                    }
                                }
                                .accessibilityIdentifier("ProductCell_\(product.id)")
                            }
                            .listStyle(.plain)
                            .accessibilityIdentifier("ProductList")
                        }
                            
                    }
                    .navigationTitle("Products")
                    .task {
                        await viewModel.loadProducts()
                    }
                }
                
            }
        }
