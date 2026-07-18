//
//  ProductService.swift
//  SomaApp
//
//  Created by wafaa farrag on 18/07/2026.
//

import Foundation

class ProductService: ProductServiceProtocol {
    
    private let apiClient: APIClientProtocol
    private let baseURl: URL
    
    init(apiClient: APIClientProtocol, baseURl: URL = APIConfigrstion.baseUrl) {
        self.apiClient = apiClient
        self.baseURl = baseURl
    }
    
    func fetchProduct() async throws -> [Product] {
        let url = baseURl.appending(path: "products")
        let request = URLRequest(url: url)
        let response: ProductResponse = try await apiClient.request(request)
        return response.products
        
    }
    
    func searchWith(query: String) async throws -> [Product] {
      
        let searchUrl = baseURl.appending(path: "products/search")
        
       var component = URLComponents(url: searchUrl, resolvingAgainstBaseURL: false)
        
        component?.queryItems = [URLQueryItem(name: "q", value: query)]

        guard let url = component?.url else {
            throw URLError(.badURL)
        }

        let request = URLRequest(url: url)
        
        let response: ProductResponse = try await apiClient.request(request)
        
        return response.products
        
    }
    
    
}
