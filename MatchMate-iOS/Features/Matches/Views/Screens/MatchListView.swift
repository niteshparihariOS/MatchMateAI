//
//  MatchListView.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import SwiftUI

struct MatchListView: View {
    
    @StateObject private var viewModel = MatchListViewModel()
    
    var body: some View {
        
        NavigationStack {
            
            Group {
                
                if viewModel.isLoading {
                    
                    ProgressView("Loading Matches...")
                    
                } else if let errorMessage = viewModel.errorMessage {
                    
                    VStack(spacing: 12) {
                        
                        Text(errorMessage)
                        
                        Button("Retry") {
                            Task {
                                await viewModel.fetchProfiles()
                            }
                        }
                    }
                    
                } else {
                    
                    ScrollView {
                        
                        LazyVStack(spacing: 20) {
                            
                            ForEach(viewModel.profiles) { profile in
                                MatchCardView(profile: profile)
                            }
                        }
                        .padding(.vertical)
                    }
                }
            }
            .navigationTitle("MatchMate AI")
            .task {
                await viewModel.fetchProfiles()
            }
        }
    }
}
