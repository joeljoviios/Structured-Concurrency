//
//  Posts.swift
//  ValueLabsDemo
//
//  Created by Joel on 04/12/25.
//

import Foundation

struct Posts: Identifiable, Codable {
    var id: Int
    var title: String
    var body: String
}
