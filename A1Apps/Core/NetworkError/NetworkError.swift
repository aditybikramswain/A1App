//
//  NetworkError.swift
//  A1Apps
//
//  Created by Aditya Bikram Swain on 20/09/25.
//

import Foundation
enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case noData
    case decodingError(Error)
    case serverError(statusCode: Int)
    case underlying(Error)   // Wraps any other system error
}
// MARK: - Helper for Alert Binding
struct ErrorWrapper: Identifiable {
    let id = UUID()
    let message: String
}

