//
//  ProductServiceProtocol.swift
//  SomaApp
//
//  Created by wafaa farrag on 18/07/2026.
//

import Foundation

protocol ProductServiceProtocol {
    
    func fetchProduct()async throws-> [Product]
    
    func searchWith(query: String) async throws-> [Product]
    
}
