//
//  APIClient.swift
//  SomaApp
//
//  Created by wafaa farrag on 18/07/2026.
//

import Foundation

final class APIClient: APIClientProtocol {
    
    private let session: URLSession
    private let decoder: JSONDecoder
    
    init( session: URLSession = URLSession.shared, decoder: JSONDecoder = JSONDecoder()) {
        self.session = session
        self.decoder = decoder
    }
    
    func request<T>(_ request: URLRequest) async throws -> T where T : Decodable {
        
     let (data , response)  =  try await session.data(for: request)
        
        guard let httpresponse = response as? HTTPURLResponse , (200...299).contains(httpresponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        return try decoder.decode(T.self, from: data)
        
    }
        
    }

