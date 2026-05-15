//
//  MatchListViewModel.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import Foundation
import Combine

@MainActor
final class MatchListViewModel: ObservableObject {
    
    @Published var profiles: [MatchProfile] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let repository: MatchRepositoryProtocol
    
    init(repository: MatchRepositoryProtocol = MatchRepository()) {
        self.repository = repository
    }
    
    func fetchProfiles() async {
        
        isLoading = true
        errorMessage = nil
        
        do {
            profiles = try await repository.fetchProfiles()
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}
