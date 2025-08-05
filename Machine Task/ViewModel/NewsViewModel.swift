//
//  NewsViewModel.swift
//  Machine Task
//
//  Created by Ayush Sharma on 23/07/25.
//

import Foundation



class NewsViewModel {
   
  
        var allArticles: [ArticleMetadataEntity] = []
        var groupedArticles: [String: [ArticleMetadataEntity]] = [:]
        var sortedAuthors: [String] = []
        var currentPage = 0
        let pageSize = 5

    
    
  
        func fetchArticlesFromCoreData(forRole role: String, username: String) {
            allArticles = CoreDataManager.shared.fetchAllArticles()
            if role == "Author" {
                allArticles = allArticles.filter { $0.author == username }
            } else {
                let grouped = Dictionary(grouping: allArticles) { $0.author ?? "Unknown" }
                groupedArticles = grouped
                sortedAuthors = grouped.keys.sorted()
            }
        }

        func numberOfSections(forRole role: String) -> Int {
            return role == "Author" ? 1 : sortedAuthors.count
        }

        func numberOfRows(in section: Int, forRole role: String) -> Int {
            if role == "Author" {
                return allArticles.count
            } else {
                let author = sortedAuthors[section]
                return groupedArticles[author]?.count ?? 0
            }
        }

        func article(at indexPath: IndexPath, role: String) -> ArticleMetadataEntity? {
            if role == "Author" {
                return allArticles[indexPath.row]
            } else {
                let author = sortedAuthors[indexPath.section]
                return groupedArticles[author]?[indexPath.row]
            }
        }

        func titleForHeader(in section: Int) -> String {
            return sortedAuthors[section]
        }

        func paginateNextBatch(forRole role: String, username: String) {
            currentPage += 1
            fetchArticlesFromCoreData(forRole: role, username: username)
        }

        func markApprove(for selectedIDs: Set<String>, currentUser: String) {
            for article in allArticles where selectedIDs.contains(article.articleId ?? "") {
                var currentList = article.approvedBy as? [String] ?? []
                if !currentList.contains(currentUser) {
                    currentList.append(currentUser)
                    article.approvedBy = currentList as NSObject
                }
            }
            CoreDataManager.shared.saveContext()
        }
    }

    
    

