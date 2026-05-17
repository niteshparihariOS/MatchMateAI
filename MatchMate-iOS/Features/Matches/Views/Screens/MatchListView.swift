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
    
    @StateObject private var networkMonitor =
    NetworkMonitor.shared
    
    // MARK: - Body
    
    var body: some View {
        
        NavigationStack {
            
            ZStack(alignment: .top) {
                
                // Premium romantic background
                backgroundView
                
                VStack(spacing: 0) {
                    
                    // Offline banner
                    if !networkMonitor.isConnected {
                        
                        offlineBanner
                            .transition(.move(edge: .top))
                    }
                    
                    contentView
                }
            }
            
            // MARK: Navigation Bar
            
            .toolbar {
                
                ToolbarItem(placement: .principal) {
                    
                    Text("MatchMate")
                        .font(.system(size: 30, weight: .heavy))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [
                                    AppTheme.premiumGold,
                                    Color.white,
                                    Color(
                                        red: 1.0,
                                        green: 0.34,
                                        blue: 0.38
                                    )
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .shadow(
                            color: AppTheme.primaryRed.opacity(0.45),
                            radius: 10,
                            y: 4
                        )
                }
            }
            .toolbarBackground(.hidden, for: .navigationBar)
            
            .task {
                
                // Fetch profiles
                await viewModel.fetchProfiles()
            }
        }
    }
}

// MARK: - Main Content

private extension MatchListView {
    
    @ViewBuilder
    var contentView: some View {
        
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
}

// MARK: - UI Components

private extension MatchListView {
    
    // MARK: Premium Romantic Background
    
    var backgroundView: some View {
        
        ZStack {
            
            // MARK: Base Premium Gradient
            
            LinearGradient(
                colors: [
                    Color(
                        red: 0.22,
                        green: 0.03,
                        blue: 0.08
                    ),
                    
                    Color(
                        red: 0.42,
                        green: 0.05,
                        blue: 0.12
                    ),
                    
                    Color(
                        red: 0.62,
                        green: 0.10,
                        blue: 0.18
                    )
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // MARK: Main Red Ambient Glow
            
            Circle()
                .fill(
                    AppTheme.secondaryRed
                        .opacity(0.22)
                )
                .frame(width: 340)
                .blur(radius: 110)
                .offset(x: 180, y: -220)
            
            // MARK: Secondary Red Layer
            
            Circle()
                .fill(
                    AppTheme.primaryRed
                        .opacity(0.14)
                )
                .frame(width: 320)
                .blur(radius: 130)
                .offset(x: -120, y: 260)
            
            // MARK: Premium Gold Glow
            
            Circle()
                .fill(
                    AppTheme.premiumGold
                        .opacity(0.10)
                )
                .frame(width: 240)
                .blur(radius: 100)
                .offset(x: -150, y: 420)
        }
    }
    
    // MARK: Offline Banner
    
    var offlineBanner: some View {
        
        HStack(spacing: 10) {
            
            Image(systemName: "wifi.slash")
            
            Text("Offline Mode")
                .fontWeight(.semibold)
        }
        .font(.subheadline)
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(
            AppTheme.primaryGradient
        )
    }
    
    // MARK: Profile List
    
    var profileListView: some View {
        
        ScrollView(showsIndicators: false) {
            
            VStack(spacing: 20) {
                
                headerSection
                
                ForEach(viewModel.profiles) { profile in
                    
                    MatchCardView(
                        profile: profile,
                        
                        onAccept: {
                            viewModel.updateDecision(
                                for: profile,
                                decision: .accepted
                            )
                        },
                        
                        onDecline: {
                            viewModel.updateDecision(
                                for: profile,
                                decision: .declined
                            )
                        }
                    )
                }
            }
            .padding(.top, 8)
            .padding(.bottom, 20)
        }
        .refreshable {
            
            // Pull to refresh
            await viewModel.fetchProfiles()
        }
    }
    
    // MARK: Header
    
    var headerSection: some View {
        
        VStack(alignment: .leading, spacing: 10) {
            
            Text("Discover Your Matches")
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(.white)
            
            Text(
                "AI-powered compatibility insights crafted for premium matchmaking experiences."
            )
            .font(.subheadline)
            .foregroundStyle(
                Color.white.opacity(0.82)
            )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 24)
        .padding(.bottom, 2)
    }
    
    // MARK: Loading View
    
    var loadingView: some View {
        
        VStack(spacing: 18) {
            
            ProgressView()
                .tint(.white)
                .scaleEffect(1.4)
            
            Text("Finding Your Best Matches...")
                .font(.headline)
                .foregroundStyle(.white)
        }
        .padding(32)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(Color.white.opacity(0.10))
        )
        .padding()
    }
    
    // MARK: Empty State
    
    var emptyStateView: some View {
        
        VStack(spacing: 18) {
            
            Image(systemName: "person.slash")
                .font(.system(size: 54))
                .foregroundStyle(.white)
            
            Text("No Matches Found")
                .font(.title3.bold())
                .foregroundStyle(.white)
            
            Text("Please try again later.")
                .foregroundStyle(.white.opacity(0.75))
        }
        .padding(32)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(Color.white.opacity(0.10))
        )
        .padding()
    }
    
    // MARK: Error View
    
    func errorView(message: String) -> some View {
        
        VStack(spacing: 18) {
            
            Image(systemName: "wifi.exclamationmark")
                .font(.system(size: 52))
                .foregroundStyle(.white)
            
            Text("Something Went Wrong")
                .font(.title3.bold())
                .foregroundStyle(.white)
            
            Text(message)
                .multilineTextAlignment(.center)
                .foregroundStyle(.white.opacity(0.75))
            
            Button {
                
                Task {
                    await viewModel.fetchProfiles()
                }
                
            } label: {
                
                Text("Retry")
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 28)
                    .padding(.vertical, 14)
                    .background(AppTheme.primaryGradient)
                    .clipShape(Capsule())
            }
            .padding(.top, 6)
        }
        .padding(32)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(Color.white.opacity(0.10))
        )
        .padding()
    }
}
