//
//  UserViewModel.swift
//  A1Apps
//
//  Created by Aditya Bikram Swain on 20/09/25.
//

import Foundation
import SwiftUI

@MainActor
final class UserViewModel: ObservableObject {
    
    @Published private(set) var visibleUsers: [User] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var reachedEnd: Bool = false
    
    private let pageSize: Int
    private var allUsers: [User] = []
    private var loadedIndexes: Set<Int> = []
    private let userService: UserServiceProtocol
    private var currentPage: Int = 0
    
    init(userService: UserServiceProtocol = UserService(), pageSize: Int = 20) {
        self.userService = userService
        self.pageSize = pageSize
    }
    
    func loadInitial() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil
        reachedEnd = false
        currentPage = 0
        loadedIndexes = []
        
        do {
            allUsers = try await userService.fetchUser()
            applyPage(reset: true)
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    func refresh() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil
        reachedEnd = false
        currentPage = 0
        loadedIndexes = []
        
        do {
            allUsers = try await userService.fetchUser()
            applyPage(reset: true)
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    func loadNextIfNeeded(currentItem: User?) async {
        guard !reachedEnd else { return }
        guard let currentItem = currentItem,
              let index = allUsers.firstIndex(of: currentItem),
              index == (currentPage * pageSize) - 1 else { return } // Only trigger for last item of current page
        
        applyPage(reset: false) // Load next page
    }

    
    private func applyPage(reset: Bool) {
        if reset { currentPage = 0 }
        
        let start = currentPage * pageSize
        guard start < allUsers.count else { reachedEnd = true; return }
        
        let end = min(start + pageSize, allUsers.count)
        for i in start..<end { loadedIndexes.insert(i) }
        
        visibleUsers = loadedIndexes.sorted().map { allUsers[$0] }
        currentPage += 1
        if end == allUsers.count { reachedEnd = true }
    }
}
