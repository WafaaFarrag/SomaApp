//
//  HomeViewModel.swift
//  SomaApp
//
//  Created by wafaa farrag on 18/07/2026.
//

import Foundation
import Combine

@MainActor
final class HomeViewModel {
    
   @Published private(set) var isLoading: Bool = false
   @Published private(set) var errorMessage: String?
   @Published private(set) var products: [Product] = []
    
    private let service: ProductServiceProtocol
    
    init(service: ProductServiceProtocol) {
        self.service = service
    }
    
    func fetchProducts() async {
        isLoading = true
        errorMessage = nil
        defer {
            isLoading = false
        }
        do {
            let result = try await service.fetchProduct()
            products = result
            
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    
    
    
}
