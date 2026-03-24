//
//  CommentView.swift
//  MVVMSwiftData
//
//  Created by G Yacobu on 23/03/26.
//

import SwiftUI

struct ProductView: View {
    
    @StateObject private var viewModel: ProductListViewModel
    private let container: AppContainer
    
    init(container: AppContainer) {
        
        self.container = container
        _viewModel = StateObject(wrappedValue: container.makeProductListVM())
        
    }
    
    var body: some View {
        
        NavigationStack {
            List(viewModel.productList) { product in
                NavigationLink {
                    ProductDetailView(viewModel: container.makeProductDetailVM(productID: product.id))
                    
                    
                } label: {
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(product.title)
                                            .font(.headline)
                    
                                        Text("\(AppConstants.currencySymbol)\(product.price, specifier: "%.2f")")
                                            .foregroundStyle(.green)
                                            .font(.subheadline)
                                    }
                }

                
                

            }
            .navigationTitle(UIConstants.productlistTitle)
            .task {
                await viewModel.loadProductList()
            }
        }
        
    }
}

#Preview {
   // CommentView()
}
