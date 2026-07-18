//
//  ProductResponse.swift
//  SomaApp
//
//  Created by wafaa farrag on 18/07/2026.
//


import Foundation

struct ProductResponse: Decodable {
    let products: [Product]
}

struct Product: Decodable {
    let id: Int
    let title: String
    let description: String
    let price: Double
    let thumbnail: String
}