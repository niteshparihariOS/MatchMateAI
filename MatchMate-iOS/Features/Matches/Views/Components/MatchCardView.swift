//
//  MatchCardView.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import SwiftUI
import Kingfisher

struct MatchCardView: View {
    
    let profile: MatchProfile
    
    var body: some View {
        
        VStack(spacing: 16) {
            
            KFImage(URL(string: profile.imageURL))
                .resizable()
                .placeholder {
                    ProgressView()
                }
                .aspectRatio(contentMode: .fill)
                .frame(height: 280)
                .clipShape(RoundedRectangle(cornerRadius: 24))
            
            VStack(spacing: 8) {
                
                Text(profile.name)
                    .font(.title2.bold())
                
                Text("\(profile.age) yrs")
                    .foregroundStyle(.secondary)
                
                Text(profile.cityState)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            HStack(spacing: 16) {
                
                Circle()
                    .fill(Color.red.opacity(0.15))
                    .frame(width: 56, height: 56)
                    .overlay {
                        Image(systemName: "xmark")
                            .font(.title3.bold())
                            .foregroundStyle(.red)
                    }
                
                Circle()
                    .fill(Color.green.opacity(0.15))
                    .frame(width: 56, height: 56)
                    .overlay {
                        Image(systemName: "heart.fill")
                            .font(.title3)
                            .foregroundStyle(.green)
                    }
            }
            .padding(.top, 8)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 28)
                .fill(.background)
                .shadow(color: .black.opacity(0.08), radius: 10, y: 6)
        )
        .padding(.horizontal)
    }
}
