//
//  NetworkError.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import Foundation

enum NetworkError: LocalizedError {
    
    case invalidResponse
    case decodingError
    case serverError
    
    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "Invalid server response"
            
        case .decodingError:
            return "Failed to decode data"
            
        case .serverError:
            return "Something went wrong"
        }
    }
}
