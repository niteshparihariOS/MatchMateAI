//
//  MatchRepository.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import Foundation

// MARK: - Repository Protocol

protocol MatchRepositoryProtocol {
    
    func fetchProfiles() async throws -> [MatchProfile]
}

// MARK: - Match Repository

final class MatchRepository: MatchRepositoryProtocol {
    
    // MARK: - Private Properties
    
    private let service = MatchService()
    
    private let profileStorage =
    ProfileStorage.shared
    
    // MARK: - Fetch Profiles
    
    /// Fetches profiles from API when online.
    ///
    /// Falls back to cached Core Data profiles
    /// during offline mode.
    func fetchProfiles() async throws -> [MatchProfile] {
        
        // Check internet connection
        let isConnected =
        NetworkMonitor.shared.isConnected
        
        // ONLINE MODE
        if isConnected {
            
            do {
                
                // Fetch fresh profiles
                let profiles =
                try await service.fetchProfiles()
                
                // Cache profiles locally
                profileStorage.saveProfiles(profiles)
                
                return profiles
                
            } catch {
                
                // Fallback to cache if API fails
                let cachedProfiles =
                profileStorage.fetchProfiles()
                
                if !cachedProfiles.isEmpty {
                    return cachedProfiles
                }
                
                throw error
            }
        }
        
        // OFFLINE MODE
        
        let cachedProfiles =
        profileStorage.fetchProfiles()
        
        // Return cached profiles if available
        if !cachedProfiles.isEmpty {
            return cachedProfiles
        }
        
        // No cached data available
        throw NSError(
            domain: "OfflineError",
            code: -1,
            userInfo: [
                NSLocalizedDescriptionKey:
                "No internet connection and no cached profiles available."
            ]
        )
    }
}
