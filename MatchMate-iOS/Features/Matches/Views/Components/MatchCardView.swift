//
//  MatchCardView.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 15/05/26.
//

import SwiftUI
import Kingfisher

// MARK: - Match Card View

struct MatchCardView: View {
    
    // MARK: - Properties
    
    let profile: MatchProfile
    
    let onAccept: () -> Void
    let onDecline: () -> Void
    
    // Horizontal card offset
    @State private var offsetX: CGFloat = 0
    
    // Explicitly tracks if a valid horizontal swipe gesture is actively occurring
    @State private var isSwipingHorizontally = false
    
    // MARK: - Body
    
    var body: some View {
        
        VStack(spacing: 16) {
            
            profileImageSection
            
            profileInfoSection
            
            decisionSection
        }
        .padding()
        .background(cardBackground)
        .padding(.horizontal)
        
        // Card movement
        .offset(x: offsetX)
        
        // Slight rotation during swipe
        .rotationEffect(.degrees(Double(offsetX / 25)))
        
        // Smooth responsive spring animation tracking
        .animation(.spring(response: 0.35, dampingFraction: 0.7), value: offsetX)
        
        // Listens to both ScrollView and DragGesture simultaneously
        .simultaneousGesture(cardSwipeGesture)
    }
}

// MARK: - UI Sections

private extension MatchCardView {
    
    // Profile image
    var profileImageSection: some View {
        
        KFImage(URL(string: profile.imageURL))
            .resizable()
            .placeholder {
                ProgressView()
            }
            .aspectRatio(contentMode: .fill)
            .frame(height: 320)
            .clipShape(RoundedRectangle(cornerRadius: 28))
    }
    
    // Profile information
    var profileInfoSection: some View {
        
        VStack(spacing: 8) {
            
            Text(profile.name)
                .font(.title2.bold())
            
            Text("\(profile.age) yrs")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Text(profile.cityState)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
    
    // Decision section
    @ViewBuilder
    var decisionSection: some View {
        
        if let decision = profile.decision {
            
            decisionStatusView(for: decision)
            
        } else {
            
            actionButtons
        }
    }
    
    // Accept / Decline buttons
    var actionButtons: some View {
        
        HStack(spacing: 24) {
            
            actionButton(
                icon: "xmark",
                color: .red,
                action: onDecline
            )
            
            actionButton(
                icon: "heart.fill",
                color: .green,
                action: onAccept
            )
        }
        .padding(.top, 4)
    }
    
    // Reusable action button
    func actionButton(
        icon: String,
        color: Color,
        action: @escaping () -> Void
    ) -> some View {
        
        Button(action: action) {
            
            Circle()
                .fill(color.opacity(0.15))
                .frame(width: 64, height: 64)
                .overlay {
                    Image(systemName: icon)
                        .font(.title2.bold())
                        .foregroundStyle(color)
                }
        }
        .buttonStyle(.plain)
    }
    
    // Decision state UI
    func decisionStatusView(
        for decision: MatchDecision
    ) -> some View {
        
        Text(
            decision == .accepted
            ? "Member Accepted ❤️"
            : "Member Declined ✖️"
        )
        .font(.headline)
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            decision == .accepted
            ? Color.green
            : Color.red
        )
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
    
    // Card background
    var cardBackground: some View {
        
        RoundedRectangle(cornerRadius: 30)
            .fill(.background)
            .shadow(
                color: .black.opacity(0.08),
                radius: 12,
                y: 6
            )
    }
}

// MARK: - Swipe Gesture

private extension MatchCardView {
    
    var cardSwipeGesture: some Gesture {
        
        // Setting minimumDistance to 25 lets vertical scroll view gestures trigger
        // first on pure vertical movements before this interaction intercepts.
        DragGesture(minimumDistance: 25)
            
            .onChanged { value in
                
                let horizontalMovement = abs(value.translation.width)
                let verticalMovement = abs(value.translation.height)
                
                // If it's predominantly vertical and we aren't already swiping horizontally,
                // exit early to leave the ScrollView entirely unbothered.
                if !isSwipingHorizontally && verticalMovement > horizontalMovement {
                    return
                }
                
                // Lock in the horizontal tracking mode and translate card position
                isSwipingHorizontally = true
                offsetX = value.translation.width
            }
            
            .onEnded { value in
                
                let swipeThreshold: CGFloat = 120
                
                // Only evaluate choice parameters if horizontal tracking was explicitly active
                if isSwipingHorizontally {
                    if value.translation.width > swipeThreshold {
                        onAccept()
                    } else if value.translation.width < -swipeThreshold {
                        onDecline()
                    }
                }
                
                // Reset gesture tracking states smoothly
                isSwipingHorizontally = false
                withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                    offsetX = 0
                }
            }
    }
}
