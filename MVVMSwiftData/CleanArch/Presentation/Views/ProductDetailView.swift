//
//  ProductDetailView.swift
//  MVVMSwiftData
//
//  Created by G Yacobu on 23/03/26.
//

import SwiftUI

struct ProductDetailView: View {
    @StateObject private var viewModel: ProductDetailViewModel
    
    init(viewModel: ProductDetailViewModel) {
       _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                if let product = viewModel.product {
                    AsyncImage(url: URL(string: product.image)) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                        case .success(let image):
                            image.resizable()
                                .scaledToFit()
                        case .failure(let error):
                            Text(error.localizedDescription)
                        @unknown default:
                            Text("")
                        }
                    }
                    Text(product.title)
                        .font(.headline)
                    
                    Text("\(product.price)")
                        .foregroundStyle(.green)
                }
                
            }
        }
        .task {
            await viewModel.loadProduct()
        }
    }
}

#Preview {
   // ProductDetailView()
}


class AppContainer {
    
    private let api = APIClient()
    
    private var repository: ProdcutRepository {
        ProdcutRepository(api: api)
    }
    
    private var useCase:ProductUseCasesImpl {
        ProductUseCasesImpl(productAPI: repository)
    }
    
    func makeProductListVM() -> ProductListViewModel {
        ProductListViewModel(useCaseAPI: useCase)
    }
    
    func makeProductDetailVM(productID: Int) -> ProductDetailViewModel {
      return ProductDetailViewModel(caseCaseAPI: useCase, id: productID)
    }
    
}
