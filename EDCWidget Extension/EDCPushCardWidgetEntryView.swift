import WidgetKit
import SwiftUI

struct EDCPushCardWidgetEntryView : View {
    var entry: Provider.Entry
    @State private var isPushed: Bool = false
    @State private var pushOffset: CGFloat = 0
    @State private var currentTheme = PushCardTheme.themes[0]

    var body: some View {
        ZStack {
            // Background
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.black.opacity(0.1))
            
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
                WidgetPushElementView(
                    isPushed: isPushed,
                    offset: pushOffset,
                    theme: currentTheme,
                    isTop: true
                )
                
                // Bottom push element
                WidgetPushElementView(
                    isPushed: isPushed,
                    offset: pushOffset,
                    theme: currentTheme,
                    isTop: false
                )
            }
        }
        .onTapGesture {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                isPushed.toggle()
            }
        }
    }
}

struct WidgetPushElementView: View {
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
                    .overlay(
                        RoundedRectangle(cornerRadius: 4)
                            .stroke(theme.accentColor, lineWidth: 2)
                    )
            )
            .offset(y: isTop ? -offset * 0.3 : offset * 0.3)
            .scaleEffect(isPushed ? 1.05 : 1.0)
            .animation(.spring(response: 0.6, dampingFraction: 0.8), value: isPushed)
    }
}

#Preview(as: .systemMedium) {
    EDCPushCardWidget()
} timeline: {
    SimpleEntry(date: .now)
}
