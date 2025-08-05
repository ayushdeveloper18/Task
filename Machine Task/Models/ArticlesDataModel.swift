//
//  ArticlesDataModel.swift
//  Machine Task
//
//  Created by Ayush Sharma on 23/07/25.
//

import Foundation


struct ArticleDetail: Codable {
    let articleId: String
    let name: String
    let article: String
    let createdAt: String
    let updatedAt: String
    let approvedBy: [String]
}

struct ArticleMetadata: Codable {
    let articleId: String
    let author: String
    let approveCount: Int
}

//struct ArticleMetadata: Codable {
//    let articleId: String
//    let author: String
//    let description: String
//    var approvedBy: [String]
//    var approveCount: Int
//}
//
//struct ArticleDetail: Codable {
//    let articleId: String
//    let name: String
//    let article: String
//    let createdAt: String
//    let updatedAt: String
//    let approvedBy: [String]
//}
