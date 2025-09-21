//
//  APIEndPoint.swift
//  A1Apps
//
//  Created by Aditya Bikram Swain on 20/09/25.
//

import Foundation
enum APIEndPoint {
    case user
    
    var path: String {
        switch self {
        case .user:
            return "https://core-apis.a1apps.co/ios/interview-details"
        }
    }
    
    var modelType: Codable.Type {
        switch self {
        case .user:
            return UserData.self
        }
    }
}
