//
//  CommentViewModel.swift
//  MVVMSwiftData
//
//  Created by G Yacobu on 23/03/26.
//

import Combine
import Foundation

@MainActor
final class ProductListViewModel: ObservableObject {
    
    @Published var productList:[Product] = []
    @Published var product: Product?
    @Published var errorMessage: String?
    
    private let useCaseAPI: ProductCasesProtocol
    
    init(useCaseAPI: ProductCasesProtocol) {
        self.useCaseAPI = useCaseAPI
    }
    
    func loadProductList() async {
        do {
            productList = try await useCaseAPI.executeProducts()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    
}
