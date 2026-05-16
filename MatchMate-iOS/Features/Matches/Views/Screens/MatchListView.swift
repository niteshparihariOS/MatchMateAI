//
//  MatchListView.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import SwiftUI

// MARK: - Match List Screen

struct MatchListView: View {
    
    // MARK: - Properties
    
    @StateObject private var viewModel = MatchListViewModel()
    
    // MARK: - Body
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                // Premium luxury background
                backgroundGradient
                
                Group {
                    
                    // Loading State
                    if viewModel.isLoading {
                        
                        loadingView
                    }
                    
                    // Error State
                    else if let errorMessage = viewModel.errorMessage {
                        
                        errorView(message: errorMessage)
                    }
                    
                    // Empty State
                    else if viewModel.profiles.isEmpty {
                        
                        emptyStateView
                    }
                    
                    // Success State
                    else {
                        
                        profileListView
                    }
                }
            }
            
            // MARK: Navigation Styling
            
            .toolbar {
                
                ToolbarItem(placement: .principal) {
                    
                    VStack(spacing: 2) {
                        
                        Text("MatchMate AI")
                            .font(.title2.bold())
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [
                                        Color(
                                            red: 0.95,
                                            green: 0.85,
                                            blue: 0.62
                                        ),
                                        Color(
                                            red: 0.82,
                                            green: 0.70,
                                            blue: 0.42
                                        )
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        
                        Text("Premium AI Matchmaking")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.5))
                    }
                }
            }
            
            // Dark navigation appearance
            .toolbarBackground(.hidden, for: .navigationBar)
            
            .task {
                
                // Fetch profiles when screen appears
                await viewModel.fetchProfiles()
            }
        }
        .preferredColorScheme(.dark)
    }
}

// MARK: - UI Components

private extension MatchListView {
    
    // MARK: Premium Background
    
    var backgroundGradient: some View {
        
        ZStack {
            
            // Base matte black background
            Color(
                red: 0.04,
                green: 0.04,
                blue: 0.05
            )
            .ignoresSafeArea()
            
            // Soft radial glow
            RadialGradient(
                colors: [
                    Color(
                        red: 0.30,
                        green: 0.24,
                        blue: 0.12
                    ).opacity(0.22),
                    
                    .clear
                ],
                center: .topTrailing,
                startRadius: 20,
                endRadius: 600
            )
            .ignoresSafeArea()
            
            // Secondary ambient glow
            RadialGradient(
                colors: [
                    Color.white.opacity(0.03),
                    .clear
                ],
                center: .bottomLeading,
                startRadius: 20,
                endRadius: 500
            )
            .ignoresSafeArea()
        }
    }
    
    // MARK: Profile List
    
    var profileListView: some View {
        
        ScrollView(showsIndicators: false) {
            
            VStack(spacing: 5) {
                
                // Header Section
                headerSection
                
                // Match Cards
                ForEach(viewModel.profiles) { profile in
                    
                    MatchCardView(
                        profile: profile,
                        
                        // Accept Action
                        onAccept: {
                            viewModel.updateDecision(
                                for: profile,
                                decision: .accepted
                            )
                        },
                        
                        // Decline Action
                        onDecline: {
                            viewModel.updateDecision(
                                for: profile,
                                decision: .declined
                            )
                        }
                    )
                }
            }
            .padding(.top, 4)
            .padding(.bottom, 20)
        }
        .refreshable {
            
            // Pull to refresh
            await viewModel.fetchProfiles()
        }
    }
    
    // MARK: Header Section
    
    var headerSection: some View {
        
        VStack(alignment: .leading, spacing: 10) {
            
            Text("Discover Meaningful Matches")
                .font(.title.bold())
                .foregroundStyle(.white)
            
            Text("AI-powered compatibility insights crafted for premium matchmaking experiences.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.65))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 24)
        .padding(.bottom, 2)
    }
    
    // MARK: Loading View
    
    var loadingView: some View {
        
        VStack(spacing: 18) {
            
            ProgressView()
                .tint(
                    Color(
                        red: 0.90,
                        green: 0.78,
                        blue: 0.48
                    )
                )
                .scaleEffect(1.4)
            
            Text("Finding Your Best Matches...")
                .font(.headline)
                .foregroundStyle(.white.opacity(0.82))
        }
        .padding(32)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(Color.white.opacity(0.05))
        )
    }
    
    // MARK: Empty State
    
    var emptyStateView: some View {
        
        VStack(spacing: 18) {
            
            Image(systemName: "person.slash")
                .font(.system(size: 54))
                .foregroundStyle(.white.opacity(0.7))
            
            Text("No Matches Found")
                .font(.title3.bold())
                .foregroundStyle(.white)
            
            Text("Please try again later.")
                .foregroundStyle(.white.opacity(0.6))
        }
        .padding(32)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(Color.white.opacity(0.05))
        )
        .padding()
    }
    
    // MARK: Error View
    
    func errorView(message: String) -> some View {
        
        VStack(spacing: 18) {
            
            Image(systemName: "wifi.exclamationmark")
                .font(.system(size: 52))
                .foregroundStyle(.red.opacity(0.9))
            
            Text("Something Went Wrong")
                .font(.title3.bold())
                .foregroundStyle(.white)
            
            Text(message)
                .multilineTextAlignment(.center)
                .foregroundStyle(.white.opacity(0.7))
            
            Button {
                
                Task {
                    await viewModel.fetchProfiles()
                }
                
            } label: {
                
                Text("Retry")
                    .fontWeight(.semibold)
                    .foregroundStyle(.black)
                    .padding(.horizontal, 28)
                    .padding(.vertical, 14)
                    .background(
                        Capsule()
                            .fill(
                                Color(
                                    red: 0.88,
                                    green: 0.76,
                                    blue: 0.48
                                )
                            )
                    )
            }
            .padding(.top, 6)
        }
        .padding(32)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(Color.white.opacity(0.05))
        )
        .padding()
    }
}
