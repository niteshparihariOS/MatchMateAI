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
    
    // AI Compatibility Engine
    private let compatibilityEngine = CompatibilityEngine.shared
    
    // Swipe interaction states
    @State private var offsetX: CGFloat = 0
    @State private var isSwipingHorizontally = false
    
    // MARK: - Computed Properties
    
    private var compatibilityScore: Int {
        compatibilityEngine.compatibilityScore(for: profile)
    }
    
    private var personalityTags: [String] {
        compatibilityEngine.personalityTags(for: profile)
    }
    
    private var compatibilityInsight: String {
        compatibilityEngine.compatibilityInsight(for: profile)
    }
    
    // MARK: - Body
    
    var body: some View {
        
        VStack(spacing: 20) {
            
            profileImageSection
            
            profileInfoSection
            
            compatibilitySection
            
            insightSection
            
            decisionSection
        }
        .padding(18)
        .background(cardBackground)
        .padding(.horizontal)
        .offset(x: offsetX)
        .rotationEffect(.degrees(Double(offsetX / 25)))
        .animation(
            .spring(response: 0.35, dampingFraction: 0.75),
            value: offsetX
        )
        .simultaneousGesture(cardSwipeGesture)
    }
}

// MARK: - UI Sections

private extension MatchCardView {
    
    // MARK: Profile Image
    
    var profileImageSection: some View {
        
        ZStack(alignment: .bottomLeading) {
            
            KFImage(URL(string: profile.imageURL))
                .resizable()
                .placeholder {
                    ProgressView()
                }
                .aspectRatio(contentMode: .fill)
                .frame(height: 360)
                .clipShape(RoundedRectangle(cornerRadius: 30))
            
            // Elegant dark overlay
            LinearGradient(
                colors: [
                    .clear,
                    .black.opacity(0.15),
                    .black.opacity(0.82)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .clipShape(RoundedRectangle(cornerRadius: 30))
            
            // User details overlay
            VStack(alignment: .leading, spacing: 6) {
                
                Text(profile.name)
                    .font(.title.bold())
                    .foregroundStyle(.white)
                
                Text("\(profile.age) yrs • \(profile.cityState)")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.82))
            }
            .padding()
            
            compatibilityBadge
        }
    }
    
    // MARK: Compatibility Badge
    
    var compatibilityBadge: some View {
        
        VStack {
            
            HStack {
                
                Spacer()
                
                HStack(spacing: 6) {
                    
                    Image(systemName: "sparkles")
                    
                    Text("\(compatibilityScore)% Match")
                        .fontWeight(.semibold)
                }
                .font(.caption)
                .foregroundStyle(Color.black)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(
                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.95, green: 0.85, blue: 0.62),
                                    Color(red: 0.84, green: 0.70, blue: 0.45)
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                )
            }
            
            Spacer()
        }
        .padding()
    }
    
    // MARK: Profile Information
    
    var profileInfoSection: some View {
        
        HStack {
            
            Label(
                "Verified Profile",
                systemImage: "checkmark.seal.fill"
            )
            .font(.subheadline.weight(.medium))
            .foregroundStyle(Color(red: 0.88, green: 0.76, blue: 0.48))
            
            Spacer()
            
            Text("AI Powered Match")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.white.opacity(0.6))
        }
    }
    
    // MARK: Personality Tags
    
    var compatibilitySection: some View {
        
        ScrollView(.horizontal, showsIndicators: false) {
            
            HStack(spacing: 10) {
                
                ForEach(personalityTags, id: \.self) { tag in
                    
                    Text(tag)
                        .font(.caption.weight(.medium))
                        .foregroundStyle(.white.opacity(0.88))
                        .padding(.horizontal, 14)
                        .padding(.vertical, 9)
                        .background(
                            Capsule()
                                .fill(Color.white.opacity(0.06))
                        )
                        .overlay {
                            Capsule()
                                .stroke(
                                    Color.white.opacity(0.08),
                                    lineWidth: 1
                                )
                        }
                }
            }
        }
    }
    
    // MARK: AI Insight
    
    var insightSection: some View {
        
        VStack(alignment: .leading, spacing: 12) {
            
            HStack(spacing: 8) {
                
                Image(systemName: "brain.head.profile")
                    .foregroundStyle(
                        Color(red: 0.88, green: 0.76, blue: 0.48)
                    )
                
                Text("AI Compatibility Insight")
                    .font(.headline)
                    .foregroundStyle(.white)
            }
            
            Text(compatibilityInsight)
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.68))
                .lineSpacing(4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 22)
                .fill(Color.white.opacity(0.04))
        )
    }
    
    // MARK: Decision Section
    
    @ViewBuilder
    var decisionSection: some View {
        
        if let decision = profile.decision {
            
            decisionStatusView(for: decision)
            
        } else {
            
            actionButtons
        }
    }
    
    // MARK: Action Buttons
    
    var actionButtons: some View {
        
        HStack(spacing: 28) {
            
            actionButton(
                icon: "xmark",
                backgroundColor: Color.white.opacity(0.06),
                iconColor: .red.opacity(0.9),
                action: onDecline
            )
            
            actionButton(
                icon: "heart.fill",
                backgroundColor: Color(
                    red: 0.88,
                    green: 0.76,
                    blue: 0.48
                ),
                iconColor: .black,
                action: onAccept
            )
        }
        .padding(.top, 4)
    }
    
    // MARK: Reusable Button
    
    func actionButton(
        icon: String,
        backgroundColor: Color,
        iconColor: Color,
        action: @escaping () -> Void
    ) -> some View {
        
        Button(action: action) {
            
            Circle()
                .fill(backgroundColor)
                .frame(width: 72, height: 72)
                .overlay {
                    Image(systemName: icon)
                        .font(.title2.bold())
                        .foregroundStyle(iconColor)
                }
        }
        .buttonStyle(.plain)
    }
    
    // MARK: Decision State
    
    func decisionStatusView(
        for decision: MatchDecision
    ) -> some View {
        
        Text(
            decision == .accepted
            ? "Member Accepted ❤️"
            : "Member Declined ✖️"
        )
        .font(.headline.bold())
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(
                    decision == .accepted
                    ? Color.green.opacity(0.85)
                    : Color.red.opacity(0.85)
                )
        )
    }
    
    // MARK: Premium Card Background
    
    var cardBackground: some View {
        
        RoundedRectangle(cornerRadius: 34)
            .fill(
                LinearGradient(
                    colors: [
                        Color(red: 0.13, green: 0.13, blue: 0.15),
                        Color(red: 0.08, green: 0.08, blue: 0.10)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .overlay {
                RoundedRectangle(cornerRadius: 34)
                    .stroke(
                        Color.white.opacity(0.05),
                        lineWidth: 1
                    )
            }
            .shadow(
                color: .black.opacity(0.35),
                radius: 18,
                y: 10
            )
    }
}

// MARK: - Swipe Gesture

private extension MatchCardView {
    
    var cardSwipeGesture: some Gesture {
        
        DragGesture(minimumDistance: 25)
            
            .onChanged { value in
                
                let horizontalMovement = abs(value.translation.width)
                let verticalMovement = abs(value.translation.height)
                
                // Preserve natural vertical scrolling
                if !isSwipingHorizontally &&
                    verticalMovement > horizontalMovement {
                    return
                }
                
                isSwipingHorizontally = true
                offsetX = value.translation.width
            }
            
            .onEnded { value in
                
                let swipeThreshold: CGFloat = 120
                
                if isSwipingHorizontally {
                    
                    if value.translation.width > swipeThreshold {
                        onAccept()
                    }
                    
                    else if value.translation.width < -swipeThreshold {
                        onDecline()
                    }
                }
                
                isSwipingHorizontally = false
                
                withAnimation(
                    .spring(response: 0.35, dampingFraction: 0.75)
                ) {
                    offsetX = 0
                }
            }
    }
}
