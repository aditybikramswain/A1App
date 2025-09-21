//
//  CachedAsyncImage.swift
//  A1Apps
//
//  Created by Aditya Bikram Swain on 21/09/25.
//

import Foundation
import SwiftUI

struct CachedAsyncImage: View {
    let url: URL?
    let placeholder: Image
    
    @State private var image: UIImage? = nil
    
    var body: some View {
        if let uiImage = image {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
        } else {
            placeholder
                .resizable()
                .scaledToFill()
                .onAppear {
                    loadImage()
                }
        }
    }
    
    private func loadImage() {
        guard let url = url else { return }
        
        // Check cache first
        if let cached = ImageCache.shared.image(forKey: url.absoluteString) {
            self.image = cached
            return
        }
        
        // Download image if not cached
        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                if let uiImage = UIImage(data: data) {
                    ImageCache.shared.setImage(uiImage, forKey: url.absoluteString)
                    await MainActor.run {
                        self.image = uiImage
                    }
                }
            } catch {
                print("Failed to load image:", error.localizedDescription)
            }
        }
    }
}
