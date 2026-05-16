//
//  DecisionStorage.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 16/05/26.
//

import CoreData

final class DecisionStorage {
    
    static let shared = DecisionStorage()
    
    private let context = PersistenceController.shared.container.viewContext
    
    func saveDecision(
        profileId: Int,
        decision: MatchDecision
    ) {
        
        let request: NSFetchRequest<MatchDecisionEntity> = MatchDecisionEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %d", profileId)
        
        do {
            
            let existing = try context.fetch(request).first
            
            let entity = existing ?? MatchDecisionEntity(context: context)
            
            entity.id = Int64(profileId)
            entity.decision = decision.rawValue
            
            try context.save()
            
        } catch {
            print("Failed saving decision:", error)
        }
    }
    
    func fetchDecision(profileId: Int) -> MatchDecision? {
        
        let request: NSFetchRequest<MatchDecisionEntity> = MatchDecisionEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %d", profileId)
        
        do {
            
            guard let entity = try context.fetch(request).first,
                  let value = entity.decision else {
                return nil
            }
            
            return MatchDecision(rawValue: value)
            
        } catch {
            return nil
        }
    }
}
