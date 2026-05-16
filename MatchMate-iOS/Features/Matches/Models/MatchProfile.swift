//
//  MatchProfile.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import Foundation

// MARK: - Match Profile Model

struct MatchProfile: Identifiable, Codable {
    
    // Stores user decision locally
    // This value will persist using Core Data
    var decision: MatchDecision?
    
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String
    let website: String
    let address: Address
    
    // Random profile image generation
    // Using randomuser API for better UI experience
    var imageURL: String {
        "https://randomuser.me/api/portraits/\(id % 2 == 0 ? "women" : "men")/\(id * 7).jpg"
    }
    
    // Mock age generation
    // Since API does not provide age
    var age: Int {
        22 + (id * 3)
    }
    
    // Display formatted location
    var cityState: String {
        "\(address.city), \(address.street)"
    }
}

// MARK: - Address Model

struct Address: Codable {
    let street: String
    let city: String
}
