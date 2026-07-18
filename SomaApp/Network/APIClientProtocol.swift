//
//  APIClientProtocol.swift
//  SomaApp
//
//  Created by wafaa farrag on 18/07/2026.
//

import Foundation

protocol APIClientProtocol {
    func request<T: Decodable>(_ request: URLRequest)async throws-> T
}
