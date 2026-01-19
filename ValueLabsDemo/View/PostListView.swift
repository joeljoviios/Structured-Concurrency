//
//  PostListView.swift
//  ValueLabsDemo
//
//  Created by Joel on 04/12/25.
//

import SwiftUI
import Foundation

struct PostListView: View {
    @StateObject var postViewModel = PostViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if postViewModel.isLoading {
                    ProgressView("Loading...")
                } else if let error = postViewModel.errorMessage {
                    Text("Error: \(error)")
                        .foregroundColor(.red)
                } else {
                    List(postViewModel.posts) { post in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(post.title)
                                .font(.headline)
                            Text(post.body)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 6)
                    }
                }
            }
            .navigationTitle("Posts")
        }
        .task {
            await postViewModel.loadPosts()
        }
    }
}

//#Preview {
//    PostListView()
//}
