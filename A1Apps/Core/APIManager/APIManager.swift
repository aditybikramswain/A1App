//
//  APiManager.swift
//  A1Apps
//
//  Created by Aditya Bikram Swain on 20/09/25.
//

import Foundation

protocol NetworkServicing {
    func getData(from url: URL) async throws -> Data
}

final class APIManager: NetworkServicing {
    
    static let shared = APIManager()
    private let session: URLSession
    
    private init(session: URLSession = .shared) {
        self.session = session
    }
    
    func getData(from url: URL) async throws -> Data {
        let (data, response) = try await session.data(from: url)
        return try validate(data: data, response: response)
    }
    
    private func validate(data: Data, response: URLResponse) throws -> Data {
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.invalidResponse
        }
        return data
    }
}
