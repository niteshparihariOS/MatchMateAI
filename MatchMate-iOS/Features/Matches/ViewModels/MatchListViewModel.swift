//
//  MatchListViewModel.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import Foundation
import Combine

// MARK: - Match List ViewModel

@MainActor
final class MatchListViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var profiles: [MatchProfile] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    // MARK: - Private Properties
    
    private let repository: MatchRepositoryProtocol
    private let storage = DecisionStorage.shared
    
    // MARK: - Initializer
    
    init(repository: MatchRepositoryProtocol = MatchRepository()) {
        self.repository = repository
    }
    
    // MARK: - Fetch Profiles
    
    /// Fetches profiles from API
    /// Also restores locally stored decisions
    func fetchProfiles() async {
        
        isLoading = true
        errorMessage = nil
        
        do {
            
            // Fetch profiles from API
            var fetchedProfiles = try await repository.fetchProfiles()
            
            // Restore saved decisions from Core Data
            for index in fetchedProfiles.indices {
                
                let profileId = fetchedProfiles[index].id
                
                fetchedProfiles[index].decision = storage.fetchDecision(
                    profileId: profileId
                )
            }
            
            profiles = fetchedProfiles
            
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    // MARK: - Update Match Decision
    
    /// Updates user decision
    /// Saves result locally using Core Data
    func updateDecision(
        for profile: MatchProfile,
        decision: MatchDecision
    ) {
        
        // Find profile index
        guard let index = profiles.firstIndex(where: {
            $0.id == profile.id
        }) else {
            return
        }
        
        // Update UI immediately
        profiles[index].decision = decision
        
        // Save decision locally
        storage.saveDecision(
            profileId: profile.id,
            decision: decision
        )
    }
}
