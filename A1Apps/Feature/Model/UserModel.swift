//
//  UserModel.swift
//  A1Apps
//
//  Created by Aditya Bikram Swain on 20/09/25.
//

import Foundation
struct UserData: Codable {
    var data: [User]
}

struct User: Codable,Equatable, Identifiable {
    var id: String { email }
    let image: String
    let email: String
    let name: String
    let age: Int
    let dob: String
}
