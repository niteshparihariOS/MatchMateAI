//
//  MatchRepository.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import Foundation

protocol MatchRepositoryProtocol {
    func fetchProfiles() async throws -> [MatchProfile]
}

final class MatchRepository: MatchRepositoryProtocol {
    
    private let apiClient: APIClient
    
    init(apiClient: APIClient = APIClient()) {
        self.apiClient = apiClient
    }
    
    func fetchProfiles() async throws -> [MatchProfile] {
        try await apiClient.fetchProfiles()
    }
}
