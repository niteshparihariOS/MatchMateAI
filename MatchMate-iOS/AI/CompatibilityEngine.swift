//
//  CompatibilityEngine.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 16/05/26.
//

import Foundation

// MARK: - Compatibility Engine

/// Generates AI-style compatibility insights
/// for matrimonial profiles.
///
/// This is a lightweight local intelligence layer
/// designed to simulate matchmaking recommendations.

final class CompatibilityEngine {
    
    // Shared singleton instance
    static let shared = CompatibilityEngine()
    
    private init() {}
    
    // MARK: - Generate Compatibility Score
    
    /// Generates a compatibility percentage
    /// based on profile attributes.
    func compatibilityScore(for profile: MatchProfile) -> Int {
        
        // Creates stable pseudo-random scores
        // between 72 and 98
        return 72 + ((profile.id * 7) % 27)
    }
    
    // MARK: - Generate Personality Tags
    
    /// Returns AI-generated personality traits.
    func personalityTags(for profile: MatchProfile) -> [String] {
        
        let tagSets: [[String]] = [
            ["Family Oriented", "Career Focused", "Calm Nature"],
            ["Creative Thinker", "Travel Lover", "Ambitious"],
            ["Fitness Enthusiast", "Independent", "Optimistic"],
            ["Spiritual", "Foodie", "Adventurous"],
            ["Tech Savvy", "Minimalist", "Goal Driven"]
        ]
        
        return tagSets[profile.id % tagSets.count]
    }
    
    // MARK: - Generate AI Insight
    
    /// Generates compatibility summary text.
    func compatibilityInsight(for profile: MatchProfile) -> String {
        
        let insights = [
            "Strong compatibility in lifestyle and communication preferences.",
            
            "Likely to build a stable and supportive long-term relationship.",
            
            "Shared interests and values indicate strong emotional compatibility.",
            
            "Both personalities complement each other exceptionally well.",
            
            "High potential for meaningful conversations and future planning."
        ]
        
        return insights[profile.id % insights.count]
    }
}
