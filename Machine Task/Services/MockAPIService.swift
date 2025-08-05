//
//  MockAPIService.swift
//  Machine Task
//
//  Created by Ayush Sharma on 23/07/25.
//

import Foundation


//class MockAPIService {
//    static let shared = MockAPIService()
//
//    func fetchArticleIDs(completion: @escaping ([String]) -> Void) {
//        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//            completion(["1", "2", "3"])
//        }
//    }
//
//    func fetchArticleMetadata(completion: @escaping ([ArticleMetadata]) -> Void) {
//        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//            completion([
//                ArticleMetadata(id: "1", author: "Robert", description: "Swift News", approvedBy: []),
//                ArticleMetadata(id: "2", author: "Alice", description: "iOS Updates", approvedBy: []),
//                ArticleMetadata(id: "3", author: "Robert", description: "Xcode Tips", approvedBy: [])
//            ])
//        }
//    }
//
//    func fetchArticleDetail(id: String, completion: @escaping (ArticleDetail) -> Void) {
//        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//            completion(ArticleDetail(id: id, content: "Full article content for ID \(id)"))
//        }
//    }
//
//    func sendUpdatedArticlesToServer(_ articles: [ArticleMetadata], completion: @escaping () -> Void) {
//        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//            print("PUT: Articles synced to server")
//            completion()
//        }
//    }
//    
//    
//}



class MockAPIService {
    static let shared = MockAPIService()
    
    private init() {}
    
    func fetchArticles(completion: @escaping ([ArticleDetail], [ArticleMetadata]) -> Void) {
        DispatchQueue.global().asyncAfter(deadline: .now() + 2.0) {
            let detailJSON = """
            [
                {
                    "articleId": "ART001",
                    "name": "Perfume",
                    "article": "Perfumes are made from essential oils and aroma compounds",
                    "createdAt": "2024-12-01T10:30:00Z",
                    "updatedAt": "2025-06-25T09:15:00Z",
                    "approvedBy": ["Mark", "John"]
                }
            ]
            """
            
            let metadataJSON = """
            [
                {"articleId": "ART001", "author": "Robert", "approveCount": 5},
                {"articleId": "ART002", "author": "Robert", "approveCount": 3},
                {"articleId": "ART003", "author": "Robert", "approveCount": 7},
                {"articleId": "ART004", "author": "Robert", "approveCount": 2}
            ]
            """
            
            let detailsData = detailJSON.data(using: .utf8)!
            let metadataData = metadataJSON.data(using: .utf8)!
            
            let details = try! JSONDecoder().decode([ArticleDetail].self, from: detailsData)
            let metadata = try! JSONDecoder().decode([ArticleMetadata].self, from: metadataData)
            
            completion(details, metadata)
        }
    }
}
