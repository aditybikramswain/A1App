//
//  UserListView.swift
//  A1Apps
//
//  Created by Aditya Bikram Swain on 20/09/25.
//

import SwiftUI

struct UserListView: View {
    
    @StateObject private var viewModel = UserViewModel(pageSize: 10)
    
    var body: some View {
        NavigationView {
            List {
                // Display each user
                ForEach(viewModel.visibleUsers) { user in
                    UserRowView(user: user)
                        .onAppear {
                            Task {
                                await viewModel.loadNextIfNeeded(currentItem: user)
                            }
                        }
                }

                if viewModel.isLoading && !viewModel.visibleUsers.isEmpty {
                    HStack {
                        Spacer()
                        ProgressView("Loading next page…")
                        Spacer()
                    }
                }

                // Show loading indicator at the bottom while fetching more
                if viewModel.isLoading && !viewModel.visibleUsers.isEmpty {
                    HStack {
                        Spacer()
                        ProgressView()
                        Spacer()
                    }
                }
            }
            .refreshable {
                // Pull-to-refresh
                await viewModel.refresh()
            }
            .navigationTitle("Users")
            .overlay {
                // Show full-screen loader for initial load
                if viewModel.isLoading && viewModel.visibleUsers.isEmpty {
                    ProgressView("Loading...")
                        .progressViewStyle(CircularProgressViewStyle())
                }
            }
            .alert(item: Binding(
                get: { viewModel.errorMessage.map { ErrorWrapper(message: $0) } },
                set: { _ in viewModel.errorMessage = nil }
            )) { errorWrapper in
                Alert(title: Text("Error"), message: Text(errorWrapper.message), dismissButton: .default(Text("OK")))
            }
            .task {
                // Load initial data when view appears
                await viewModel.loadInitial()
            }
        }
    }
}
