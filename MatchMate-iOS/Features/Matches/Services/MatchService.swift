//
//  MatchService.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 16/05/26.
//

import Foundation

// MARK: - Match Service

/// Handles all API requests
/// related to matchmaking profiles.

final class MatchService {
    
    // MARK: - API Endpoint
    
    private let baseURL =
    "https://jsonplaceholder.typicode.com/users"
    
    // MARK: - Fetch Profiles
    
    /// Fetches profile list from remote API.
    func fetchProfiles() async throws -> [MatchProfile] {
        
        guard let url = URL(string: baseURL) else {
            
            throw URLError(.badURL)
        }
        
        // Perform network request
        let (data, response) =
        try await URLSession.shared.data(from: url)
        
        // Validate server response
        guard let httpResponse =
                response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode else {
            
            throw URLError(.badServerResponse)
        }
        
        // Decode JSON response
        let profiles =
        try JSONDecoder().decode(
            [MatchProfile].self,
            from: data
        )
        
        return profiles
    }
}
