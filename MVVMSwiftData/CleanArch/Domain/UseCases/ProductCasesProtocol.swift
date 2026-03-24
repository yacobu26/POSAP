//
//  ProductCasesProtocol.swift
//  MVVMSwiftData
//
//  Created by G Yacobu on 23/03/26.
//

import Foundation

protocol ProductCasesProtocol {
    func executeProducts()async throws -> [Product]
    func executeProduct(id: Int)async throws -> Product
}
