//
//  GetCommentUseCase.swift
//  MVVMSwiftData
//
//  Created by G Yacobu on 23/03/26.
//

import Foundation

final class ProductUseCasesImpl: ProductCasesProtocol {
   
    private let productAPI: ProductRepositoryProtocol
    
    init(productAPI: ProductRepositoryProtocol) {
        self.productAPI = productAPI
    }
    
    
    
    func executeProducts() async throws -> [Product] {
       try await productAPI.getProducts()
    }
    
    func executeProduct(id: Int) async throws -> Product {
        try await productAPI.getProduct(id: id)
    }
    
}
