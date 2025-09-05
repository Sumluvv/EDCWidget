import Foundation
import SwiftUI

// MARK: - Push Card State Management
class PushCardState: ObservableObject {
    @Published var isPushed: Bool = false
    @Published var pushOffset: CGFloat = 0
    @Published var animationProgress: Double = 0
    
    // Animation configuration
    let maxPushOffset: CGFloat = 60
    let animationDuration: Double = 0.3
    let springResponse: Double = 0.6
    let springDampingFraction: Double = 0.8
    
    // Haptic feedback configuration
    let hapticThreshold: CGFloat = 20 // Minimum distance to trigger haptic
    var hasTriggeredHaptic: Bool = false
    
    func updatePushOffset(_ offset: CGFloat) {
        let clampedOffset = max(0, min(offset, maxPushOffset))
        pushOffset = clampedOffset
        animationProgress = Double(clampedOffset / maxPushOffset)
        
        // Trigger haptic feedback when crossing threshold
        if clampedOffset > hapticThreshold && !hasTriggeredHaptic {
            HapticManager.shared.triggerPushHaptic()
            hasTriggeredHaptic = true
        } else if clampedOffset <= hapticThreshold {
            hasTriggeredHaptic = false
        }
    }
    
    func completePush() {
        withAnimation(.spring(response: springResponse, dampingFraction: springDampingFraction)) {
            isPushed = true
            pushOffset = maxPushOffset
            animationProgress = 1.0
        }
        
        // Trigger completion haptic
        HapticManager.shared.triggerCompletionHaptic()
    }
    
    func resetPush() {
        withAnimation(.spring(response: springResponse, dampingFraction: springDampingFraction)) {
            isPushed = false
            pushOffset = 0
            animationProgress = 0
            hasTriggeredHaptic = false
        }
    }
    
    func togglePush() {
        if isPushed {
            resetPush()
        } else {
            completePush()
        }
    }
}

// MARK: - Push Card Theme
struct PushCardTheme {
    let name: String
    let outerColor: Color
    let innerColor: Color
    let accentColor: Color
    let textureIntensity: Double
    
    static let themes: [PushCardTheme] = [
        PushCardTheme(
            name: "Classic Silver",
            outerColor: Color(red: 0.8, green: 0.8, blue: 0.85),
            innerColor: Color(red: 0.6, green: 0.4, blue: 0.2),
            accentColor: Color(red: 0.9, green: 0.9, blue: 0.95),
            textureIntensity: 0.3
        ),
        PushCardTheme(
            name: "Brushed Gold",
            outerColor: Color(red: 0.9, green: 0.8, blue: 0.4),
            innerColor: Color(red: 0.7, green: 0.5, blue: 0.3),
            accentColor: Color(red: 1.0, green: 0.9, blue: 0.6),
            textureIntensity: 0.4
        ),
        PushCardTheme(
            name: "Titanium",
            outerColor: Color(red: 0.6, green: 0.6, blue: 0.65),
            innerColor: Color(red: 0.4, green: 0.3, blue: 0.2),
            accentColor: Color(red: 0.7, green: 0.7, blue: 0.75),
            textureIntensity: 0.5
        )
    ]
}
