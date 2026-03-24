//
//  APIClient.swift
//  MVVMSwiftData
//
//  Created by G Yacobu on 23/03/26.
//

import Foundation

final class APIClient: APIClientProtocol {
    func fetchProducts<T: Decodable>() async throws -> [T] {
        let url = URL(string: APIConstants.baseURL + APIConstants.products)!
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([T].self, from: data)
        
    }
    
    func fetchProduct<T: Decodable>(id: Int) async throws -> T {
        let url = URL(string: APIConstants.baseURL + APIConstants.products + "/\(id)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(T.self, from: data)
        
    }
    
    
    
}
