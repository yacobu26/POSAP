//
//  ProdcutRepository.swift
//  MVVMSwiftData
//
//  Created by G Yacobu on 23/03/26.
//

import Foundation

final class ProdcutRepository: ProductRepositoryProtocol {
    private let api: APIClientProtocol
    
    init(api: APIClientProtocol) {
        self.api = api
    }
    
    func getProducts() async throws -> [Product] {
        let response:[Product] = try await api.fetchProducts()
        return response
    }
    
    func getProduct(id: Int) async throws -> Product {
        let response: Product = try await api.fetchProduct(id: id)
        return response
    }
    
    
    
}
