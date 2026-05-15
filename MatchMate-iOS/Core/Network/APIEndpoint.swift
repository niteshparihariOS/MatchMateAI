//
//  APIEndpoint.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import Foundation

enum APIEndpoint {
    
    static let baseURL = "https://jsonplaceholder.typicode.com"
    
    case users
    
    var url: URL {
        switch self {
        case .users:
            return URL(string: "\(Self.baseURL)/users")!
        }
    }
}
