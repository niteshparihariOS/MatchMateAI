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
            
            Group {
                
                // Loading State
                if viewModel.isLoading {
                    
                    ProgressView("Loading Matches...")
                }
                
                // Error State
                else if let errorMessage = viewModel.errorMessage {
                    
                    errorView(message: errorMessage)
                }
                
                // Empty State
                else if viewModel.profiles.isEmpty {
                    
                    ContentUnavailableView(
                        "No Matches Found",
                        systemImage: "person.slash"
                    )
                }
                
                // Success State
                else {
                    
                    profileListView
                }
            }
            .navigationTitle("MatchMate AI")
            .task {
                
                // Fetch profiles when screen appears
                await viewModel.fetchProfiles()
            }
        }
    }
}

// MARK: - UI Components

private extension MatchListView {
    
    // Profile listing
    var profileListView: some View {
        
        ScrollView {
            
            // Using a standard VStack ensures gesture event propagation works
            // perfectly across all cells without layout recycling interference.
            VStack(spacing: 20) {
                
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
            .padding(.vertical)
        }
    }
    
    // Error view with retry action
    func errorView(message: String) -> some View {
        
        VStack(spacing: 16) {
            
            Image(systemName: "wifi.exclamationmark")
                .font(.system(size: 42))
                .foregroundStyle(.red)
            
            Text(message)
                .multilineTextAlignment(.center)
            
            Button {
                
                Task {
                    await viewModel.fetchProfiles()
                }
                
            } label: {
                
                Text("Retry")
                    .fontWeight(.semibold)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
            }
        }
        .padding()
    }
}
