//
//  ProfileStorage.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 16/05/26.
//

import CoreData
import Foundation

// MARK: - Profile Storage

/// Handles local caching of user profiles
/// using Core Data.
///
/// This enables:
/// - Offline support
/// - Persistent cached profiles
/// - Faster app launches

final class ProfileStorage {
    
    // MARK: - Shared Instance
    
    static let shared = ProfileStorage()
    
    // MARK: - Private Properties
    
    private let context =
    PersistenceController.shared.container.viewContext
    
    // MARK: - Save Profiles
    
    /// Saves fetched profiles locally.
    ///
    /// Existing cached profiles are cleared first
    /// to avoid duplicate entries.
    func saveProfiles(_ profiles: [MatchProfile]) {
        
        // Remove old cached profiles
        clearProfiles()
        
        // Save latest profiles
        for profile in profiles {
            
            let entity = CachedProfileEntity(context: context)
            
            entity.id = Int64(profile.id)
            entity.name = profile.name
            entity.username = profile.username
            entity.email = profile.email
            entity.phone = profile.phone
            entity.website = profile.website
            entity.city = profile.address.city
            entity.street = profile.address.street
            entity.imageURL = profile.imageURL
        }
        
        do {
            
            try context.save()
            
            print("✅ Profiles cached successfully")
            
        } catch {
            
            print("❌ Failed to cache profiles:", error)
        }
    }
    
    // MARK: - Fetch Cached Profiles
    
    /// Loads cached profiles from Core Data.
    func fetchProfiles() -> [MatchProfile] {
        
        let request: NSFetchRequest<CachedProfileEntity> =
        CachedProfileEntity.fetchRequest()
        
        do {
            
            let cachedProfiles = try context.fetch(request)
            
            return cachedProfiles.map { entity in
                
                MatchProfile(
                    decision: DecisionStorage.shared.fetchDecision(
                        profileId: Int(entity.id)
                    ),
                    id: Int(entity.id),
                    name: entity.name ?? "",
                    username: entity.username ?? "",
                    email: entity.email ?? "",
                    phone: entity.phone ?? "",
                    website: entity.website ?? "",
                    address: Address(
                        street: entity.street ?? "",
                        city: entity.city ?? ""
                    )
                )
            }
            
        } catch {
            
            print("❌ Failed to fetch cached profiles:", error)
            
            return []
        }
    }
    
    // MARK: - Clear Cached Profiles
    
    /// Removes old cached profile data.
    private func clearProfiles() {
        
        let request: NSFetchRequest<NSFetchRequestResult> =
        CachedProfileEntity.fetchRequest()
        
        let deleteRequest =
        NSBatchDeleteRequest(fetchRequest: request)
        
        do {
            
            try context.execute(deleteRequest)
            
        } catch {
            
            print("❌ Failed clearing cached profiles:", error)
        }
    }
}
