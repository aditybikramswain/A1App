//
//  ImageCache.swift
//  A1Apps
//
//  Created by Aditya Bikram Swain on 21/09/25.
//

import Foundation
import UIKit

final class ImageCache {
    static let shared = ImageCache()
    
    private init() {}
    
    private var cache: NSCache<NSString, UIImage> = NSCache()
    
    func image(forKey key: String) -> UIImage? {
        cache.object(forKey: key as NSString)
    }
    
    func setImage(_ image: UIImage, forKey key: String) {
        cache.setObject(image, forKey: key as NSString)
    }
}
