//
//  CommentRepositoryProtocol.swift
//  MVVMSwiftData
//
//  Created by G Yacobu on 23/03/26.
//

import Foundation

protocol ProductRepositoryProtocol {
    func getProducts() async throws -> [Product]
    func getProduct(id: Int) async throws -> Product
    
}
