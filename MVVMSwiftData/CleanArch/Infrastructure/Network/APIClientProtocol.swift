//
//  APIClientProtocol.swift
//  MVVMSwiftData
//
//  Created by G Yacobu on 23/03/26.
//

import Foundation
import Combine

protocol APIClientProtocol {
    func fetchProducts<T: Decodable>() async throws -> [T]
    func fetchProduct<T: Decodable>(id: Int) async throws -> T
}

