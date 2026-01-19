//
//  APIManager.swift
//  ValueLabsDemo
//
//  Created by Joel on 04/12/25.
//

import Foundation

protocol PostAPIService {
    func fetchPost() async throws -> [Posts]
}


struct PostAPI: PostAPIService {
    func fetchPost() async throws -> [Posts] {
        let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!
       // let session = URLSession(configuration: .default)
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([Posts].self, from: data)
    }
}



