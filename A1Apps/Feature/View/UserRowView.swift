//
//  UserRowView.swift
//  A1Apps
//
//  Created by Aditya Bikram Swain on 21/09/25.
//

import SwiftUI

struct UserRowView: View {
    let user: User
    
    var body: some View {
        HStack(spacing: 15) {
            CachedAsyncImage(
                url: URL(string: user.image),
                placeholder: Image(systemName: "person.circle")
            )
            .frame(width: 50, height: 50)
            .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 5) {
                Text(user.name)
                    .font(.headline)
                Text(user.email)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                Text("Age: \(user.age)")
                    .font(.caption)
            }
        }
        .padding(.vertical, 5)
    }
}

