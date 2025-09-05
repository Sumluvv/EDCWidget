import SwiftUI

struct PushCardView: View {
    @StateObject private var pushCardState = PushCardState()
    @State private var currentTheme = PushCardTheme.themes[0]
    @State private var dragOffset: CGFloat = 0
    
    var body: some View {
        ZStack {
            // Background
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.black.opacity(0.1))
                .frame(width: 120, height: 200)
            
            // Outer casing (metallic frame)
            RoundedRectangle(cornerRadius: 14)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            currentTheme.outerColor,
                            currentTheme.outerColor.opacity(0.8),
                            currentTheme.outerColor.opacity(0.6)
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 110, height: 190)
                .overlay(
                    // Metallic texture overlay
                    RoundedRectangle(cornerRadius: 14)
                        .fill(
                            RadialGradient(
                                gradient: Gradient(colors: [
                                    Color.white.opacity(0.3),
                                    Color.clear,
                                    Color.black.opacity(0.1)
                                ]),
                                center: .topLeading,
                                startRadius: 0,
                                endRadius: 100
                            )
                        )
                )
                .shadow(color: Color.black.opacity(0.3), radius: 8, x: 0, y: 4)
            
            // Inner push elements
            VStack(spacing: 8) {
                // Top push element
                PushElementView(
                    isPushed: pushCardState.isPushed,
                    offset: pushCardState.pushOffset,
                    theme: currentTheme,
                    isTop: true
                )
                
                // Bottom push element
                PushElementView(
                    isPushed: pushCardState.isPushed,
                    offset: pushCardState.pushOffset,
                    theme: currentTheme,
                    isTop: false
                )
            }
            .frame(width: 100, height: 170)
        }
        .gesture(
            DragGesture()
                .onChanged { value in
                    let newOffset = value.translation.y
                    pushCardState.updatePushOffset(newOffset)
                }
                .onEnded { value in
                    let velocity = value.velocity.y
                    let threshold: CGFloat = 30
                    
                    if pushCardState.pushOffset > threshold || velocity > 500 {
                        pushCardState.completePush()
                    } else {
                        pushCardState.resetPush()
                    }
                }
        )
        .onTapGesture {
            pushCardState.togglePush()
        }
    }
}

struct PushElementView: View {
    let isPushed: Bool
    let offset: CGFloat
    let theme: PushCardTheme
    let isTop: Bool
    
    var body: some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(
                LinearGradient(
                    gradient: Gradient(colors: [
                        theme.innerColor,
                        theme.innerColor.opacity(0.8),
                        theme.innerColor.opacity(0.6)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: 80, height: 60)
            .overlay(
                // Inner texture pattern
                RoundedRectangle(cornerRadius: 8)
                    .fill(
                        RadialGradient(
                            gradient: Gradient(colors: [
                                Color.white.opacity(0.2),
                                Color.clear,
                                Color.black.opacity(0.1)
                            ]),
                            center: .topLeading,
                            startRadius: 0,
                            endRadius: 40
                        )
                    )
            )
            .overlay(
                // U-shaped cutout
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.clear)
                    .frame(width: 20, height: 30)
                    .overlay(
                        RoundedRectangle(cornerRadius: 4)
                            .stroke(theme.accentColor, lineWidth: 2)
                    )
            )
            .offset(y: isTop ? -offset * 0.3 : offset * 0.3)
            .scaleEffect(isPushed ? 1.05 : 1.0)
            .animation(.spring(response: 0.6, dampingFraction: 0.8), value: isPushed)
            .animation(.spring(response: 0.4, dampingFraction: 0.7), value: offset)
    }
}

// MARK: - Preview
#Preview {
    VStack(spacing: 20) {
        Text("EDC Push Card Widget")
            .font(.title2)
            .fontWeight(.bold)
        
        PushCardView()
            .frame(width: 200, height: 300)
        
        Text("Drag to push or tap to toggle")
            .font(.caption)
            .foregroundColor(.secondary)
    }
    .padding()
}
