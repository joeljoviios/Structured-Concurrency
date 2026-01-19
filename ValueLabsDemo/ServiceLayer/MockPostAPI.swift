//
//  MockPostAPI.swift
//  ValueLabsDemo
//
//  Created by Joel on 04/12/25.
//

struct MockPostAPI: PostAPIService {
    func fetchPost() async throws -> [Posts] {
        return sampleData
    }
    
    var sampleData: [Posts] = [
        Posts(id: 1, title: "Mock Data 1", body: "Mock body 1"),
        Posts(id: 2, title: "Mock Data 2", body: "Mock body 2")
    ]
}
