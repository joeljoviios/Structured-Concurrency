//
//  PostViewModel.swift
//  ValueLabsDemo
//
//  Created by Joel on 04/12/25.
//

import SwiftUI

@MainActor
class PostViewModel: ObservableObject {
    @Published var posts: [Posts] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let apiService: PostAPIService

    init(apiService: PostAPIService = PostAPI()) {
        self.apiService = apiService
    }
    
    func loadPosts() async {
        isLoading = true
        errorMessage = nil
        
        do {
            posts = try await apiService.fetchPost()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
