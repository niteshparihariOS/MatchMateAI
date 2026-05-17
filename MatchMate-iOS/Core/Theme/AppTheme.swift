//
//  AppTheme.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 16/05/26.
//

import SwiftUI

// MARK: - App Theme

enum AppTheme {
    
    // MARK: Primary Brand Colors
    
    // Main premium matrimonial red
    static let primaryRed =
    Color(
        red: 0.88,
        green: 0.12,
        blue: 0.20
    )
    
    // Elegant secondary red
    static let secondaryRed =
    Color(
        red: 1.0,
        green: 0.30,
        blue: 0.34
    )
    
    // Luxury gold accent
    static let premiumGold =
    Color(
        red: 0.92,
        green: 0.78,
        blue: 0.46
    )
    
    // MARK: Background Colors
    
    // Main app background
    static let darkBackground =
    Color(
        red: 0.22,
        green: 0.03,
        blue: 0.08
    )
    
    // Soft section background
    static let background =
    Color(
        red: 0.99,
        green: 0.97,
        blue: 0.97
    )
    
    // Main card background
    static let cardBackground =
    Color.white
    
    // MARK: Text Colors
    
    static let primaryText =
    Color.black.opacity(0.88)
    
    static let secondaryText =
    Color.black.opacity(0.62)
    
    // MARK: Premium Gradients
    
    // Main brand gradient
    static let primaryGradient =
    LinearGradient(
        colors: [
            primaryRed,
            secondaryRed
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    // Gold premium gradient
    static let goldGradient =
    LinearGradient(
        colors: [
            Color(
                red: 0.95,
                green: 0.82,
                blue: 0.42
            ),
            
            Color(
                red: 0.80,
                green: 0.62,
                blue: 0.18
            )
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
