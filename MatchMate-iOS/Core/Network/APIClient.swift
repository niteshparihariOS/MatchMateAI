//
//  APIClient.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import Foundation

final class APIClient {
    
    func fetchProfiles() async throws -> [MatchProfile] {
        
        let url = APIEndpoint.users.url
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse,
              response.statusCode == 200 else {
            throw NetworkError.invalidResponse
        }
        
        do {
            return try JSONDecoder().decode([MatchProfile].self, from: data)
        } catch {
            throw NetworkError.decodingError
        }
    }
}
