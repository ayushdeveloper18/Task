import CoreData
import UIKit

class CoreDataManager {
    static let shared = CoreDataManager()

    let persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "Machine_Task") 
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Core Data loading failed \(error)")
            }
        }
        return container
    }()

    var context: NSManagedObjectContext {
        return persistentContainer.viewContext
    }

    func saveContext() {
        if context.hasChanges {
            try? context.save()
        }
    }

    func saveArticle(detail: ArticleDetail, metadata: ArticleMetadata) {
        let entity = NSEntityDescription.insertNewObject(forEntityName: "ArticleMetadataEntity", into: context)
        entity.setValue(metadata.articleId, forKey: "articleId")
        entity.setValue(metadata.author, forKey: "author")
        entity.setValue(metadata.approveCount, forKey: "approveCount")
        entity.setValue(detail.name, forKey: "name")
        entity.setValue(detail.article, forKey: "articleContent")
        entity.setValue(detail.createdAt, forKey: "createdAt")
        entity.setValue(detail.updatedAt, forKey: "updatedAt")
        entity.setValue(detail.approvedBy, forKey: "approvedBy")
        saveContext()
    }

//    func fetchAllArticles() -> [NSManagedObject] {
//        let request = NSFetchRequest<NSManagedObject>(entityName: "ArticleMetadataEntity")
//        return (try? context.fetch(request)) ?? []
//    }
    
    func fetchAllArticles() -> [ArticleMetadataEntity] {
        let request: NSFetchRequest<ArticleMetadataEntity> = ArticleMetadataEntity.fetchRequest()
        do {
            return try context.fetch(request)
        } catch {
            print("❌ Error fetching articles: \(error)")
            return []
        }
    }


    func hasArticles() -> Bool {
        return !fetchAllArticles().isEmpty
    }
}

