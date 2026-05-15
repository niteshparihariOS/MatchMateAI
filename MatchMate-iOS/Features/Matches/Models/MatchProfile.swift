//
//  MatchProfile.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import Foundation

struct MatchProfile: Identifiable, Codable {
    
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String
    let website: String
    let address: Address
    
    var imageURL: String {
        "https://randomuser.me/api/portraits/\(id % 2 == 0 ? "women" : "men")/\(id * 7).jpg"
    }
    
    var age: Int {
        22 + (id * 3)
    }
    
    var cityState: String {
        "\(address.city), \(address.street)"
    }
}

struct Address: Codable {
    let street: String
    let city: String
}
