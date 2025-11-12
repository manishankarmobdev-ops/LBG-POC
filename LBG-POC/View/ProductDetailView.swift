//
//  ProductDetailView.swift
//  LBG-POC
//
//  Created by Manishankar KP on 12/11/25.
//

import SwiftUI

struct ProductDetailView: View {
    let product: Product

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: URL(string: product.thumbnail)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }

                Text(product.title)
                    .font(.title)
                    .bold()

                Text(product.description)
                    .font(.body)

                HStack {
                    Text("💰 \(product.price, specifier: "%.2f") USD")
                        .font(.headline)
                    Spacer()
                    if let rating = product.rating {
                        Text("⭐️ \(rating, specifier: "%.1f")")
                    }
                }
                .padding(.vertical, 4)
            }
            .padding()
        }
        .navigationTitle(product.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
