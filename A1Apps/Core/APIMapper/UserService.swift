//
//  UserService.swift
//  A1Apps
//
//  Created by Aditya Bikram Swain on 20/09/25.
//

import Foundation

protocol UserServiceProtocol {
    func fetchUser() async throws -> [User]
}

final class UserService: UserServiceProtocol {
    
    var networkService: NetworkServicing
    
    init(networkService: NetworkServicing = APIManager.shared) {
        self.networkService = networkService
    }
    
    func fetchUser() async throws -> [User] {
        guard let url = URL(string: APIEndPoint.user.path) else {
            throw NetworkError.invalidURL
        }
        let data = try await networkService.getData(from: url)
        do {
            let decode = try JSONDecoder().decode(UserData.self, from: data)
            return decode.data
        } catch {
            throw NetworkError.decodingError(error)
        }
    }
}
