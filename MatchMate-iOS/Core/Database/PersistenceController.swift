//
//  PersistenceController.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 16/05/26.
//

import CoreData

final class PersistenceController {
    
    static let shared = PersistenceController()
    
    let container: NSPersistentContainer
    
    init() {
        
        container = NSPersistentContainer(name: "MatchMateAIModel")
        
        container.loadPersistentStores { _, error in
            
            if let error = error {
                fatalError("Core Data failed: \(error)")
            }
        }
        
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
}
