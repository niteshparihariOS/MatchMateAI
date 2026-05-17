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
    
    // Swipe interaction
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
        
        VStack(spacing: 18) {
            
            profileImageSection
            
            profileInfoSection
            
            compatibilitySection
            
            insightSection
            
            decisionSection
        }
        .padding(10)
        .background(cardBackground)
        
        // Floating card spacing
        .padding(.horizontal, 20)
        .padding(.vertical, 4)
        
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
                        .tint(AppTheme.premiumGold)
                }
                .aspectRatio(contentMode: .fill)
                .frame(height: 360)
                .clipShape(
                    RoundedRectangle(cornerRadius: 28)
                )
            
            // Elegant image overlay - fades deep into our black card background
            LinearGradient(
                colors: [
                    .clear,
                    AppTheme.cardBackground.opacity(0.3),
                    AppTheme.cardBackground.opacity(0.85)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .clipShape(
                RoundedRectangle(cornerRadius: 28)
            )
            
            // User details
            VStack(alignment: .leading, spacing: 6) {
                
                Text(profile.name)
                    .font(.title.bold())
                    .foregroundStyle(AppTheme.primaryText)
                
                Text("\(profile.age) yrs • \(profile.cityState)")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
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
                .foregroundStyle(Color.black.opacity(0.85))
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(
                    AppTheme.goldGradient
                )
                .clipShape(Capsule())
                .shadow(
                    color: AppTheme.premiumGold.opacity(0.35),
                    radius: 12,
                    y: 6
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
            .foregroundStyle(AppTheme.primaryRed)
            
            Spacer()
            
//            Text("AI Powered Match")
//                .font(.caption.weight(.semibold))
//                .foregroundStyle(AppTheme.premiumGold)
        }
    }
    
    // MARK: Personality Tags
    
    var compatibilitySection: some View {
        
        ScrollView(.horizontal, showsIndicators: false) {
            
            HStack(spacing: 10) {
                
                ForEach(personalityTags, id: \.self) { tag in
                    
                    Text(tag)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(
                            AppTheme.primaryRed
                        )
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(
                            Capsule()
                                .fill(
                                    Color(
                                        red: 0.98,
                                        green: 0.95,
                                        blue: 0.95
                                    )
                                )
                        )
                        .overlay(
                            Capsule()
                                .stroke(
                                    AppTheme.primaryRed.opacity(0.10),
                                    lineWidth: 1
                                )
                        )
                }
            }
        }
    }
    
    // MARK: AI Insight
    
    var insightSection: some View {
        
        VStack(alignment: .leading, spacing: 12) {
            
            HStack(spacing: 8) {
                
                Image(systemName: "brain.head.profile")
                    .foregroundStyle(AppTheme.premiumGold)
                
                Text("AI Compatibility Insight")
                    .font(.headline)
                    .foregroundStyle(AppTheme.primaryText)
            }
            
            Text(compatibilityInsight)
                .font(.subheadline)
                .foregroundStyle(AppTheme.secondaryText)
                .lineSpacing(4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 22)
                .fill(AppTheme.background) // Distinct depth separation
                .overlay(
                    RoundedRectangle(cornerRadius: 22)
                        .stroke(AppTheme.premiumGold.opacity(0.15), lineWidth: 1) // Delicate metallic border accent
                )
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
            
            // Refined Premium Decline Button
            actionButton(
                icon: "xmark",
                backgroundColors: [
                    Color(red: 0.18, green: 0.18, blue: 0.22),
                    Color(red: 0.12, green: 0.12, blue: 0.14)
                ],
                iconColor: AppTheme.primaryRed,
                action: onDecline
            )
            
            // Radiant Premium Accept Button
            actionButton(
                icon: "heart.fill",
                backgroundColors: [
                    AppTheme.primaryRed,
                    Color(red: 0.95, green: 0.35, blue: 0.45)
                ],
                iconColor: .white,
                action: onAccept
            )
        }
        .padding(.top, 4)
    }
    
    // MARK: Reusable Action Button
    
    func actionButton(
        icon: String,
        backgroundColors: [Color],
        iconColor: Color,
        action: @escaping () -> Void
    ) -> some View {
        
        Button(action: action) {
            
            Circle()
                .fill(
                    LinearGradient(
                        colors: backgroundColors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 72, height: 72)
                .overlay {
                    Image(systemName: icon)
                        .font(.title2.bold())
                        .foregroundStyle(iconColor)
                }
                .shadow(
                    color: backgroundColors.first?.opacity(0.25) ?? .clear,
                    radius: 12,
                    y: 6
                )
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
            LinearGradient(
                colors:
                    decision == .accepted
                ? [
                    Color(
                        red: 0.10,
                        green: 0.68,
                        blue: 0.40
                    ),
                    
                    Color(
                        red: 0.05,
                        green: 0.52,
                        blue: 0.30
                    )
                ]
                : [
                    Color(
                        red: 0.92,
                        green: 0.12,
                        blue: 0.18
                    ),
                    
                    Color(
                        red: 0.72,
                        green: 0.08,
                        blue: 0.14
                    )
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(
            RoundedRectangle(cornerRadius: 18)
        )
    }
    
    // MARK: Premium Card Background
    
    var cardBackground: some View {
        
        RoundedRectangle(cornerRadius: 34)
            .fill(AppTheme.cardBackground)
            .shadow(
                color: Color.black.opacity(0.35),
                radius: 24,
                y: 12
            )
    }
}

// MARK: - Swipe Gesture Extension

private extension MatchCardView {
    
    var cardSwipeGesture: some Gesture {
        
        DragGesture(minimumDistance: 25)
            
            .onChanged { value in
                
                let horizontalMovement = abs(value.translation.width)
                let verticalMovement = abs(value.translation.height)
                
                // Preserve natural vertical scrolling
                if !isSwipingHorizontally && verticalMovement > horizontalMovement {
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
                    .spring(
                        response: 0.35,
                        dampingFraction: 0.75
                    )
                ) {
                    offsetX = 0
                }
            }
    }
}

// MARK: - Color Extension Helpers

private extension Color {
    static let verticalGreenGradientStart = Color(red: 0.08, green: 0.62, blue: 0.36)
    static let verticalGreenGradientEnd = Color(red: 0.05, green: 0.45, blue: 0.27)
}
