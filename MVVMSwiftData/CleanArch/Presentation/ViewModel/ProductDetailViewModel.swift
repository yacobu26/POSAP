//
//  ProductDetailViewModel.swift
//  MVVMSwiftData
//
//  Created by G Yacobu on 23/03/26.
//

import Foundation
import Combine



final class ProductDetailViewModel: ObservableObject {
    
    
    
    @Published var product: Product?
    @Published var errorMessage: String?
    
    private let caseCaseAPI: ProductCasesProtocol
    private let id: Int
    init(caseCaseAPI: ProductCasesProtocol, id: Int) {
        self.caseCaseAPI = caseCaseAPI
        self.id = id
    }
    
    func loadProduct() async {
        do {
            product = try await caseCaseAPI.executeProduct(id: id)
        }catch {
            errorMessage = error.localizedDescription
        }
    }
    
    
    
    
}
