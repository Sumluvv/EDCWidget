import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("EDC Push Card Widget")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Add the widget to your home screen to experience the virtual EDC push card!")
                .font(.body)
                .multilineTextAlignment(.center)
                .padding()
            
            // Preview of the push card
            PushCardView()
                .frame(width: 200, height: 300)
                .scaleEffect(0.8)
            
            Text("Instructions:")
                .font(.headline)
                .padding(.top)
            
            VStack(alignment: .leading, spacing: 8) {
                Text("1. Long press on your home screen")
                Text("2. Tap the + button")
                Text("3. Search for 'EDC Push Card'")
                Text("4. Add the widget to your home screen")
            }
            .font(.caption)
            .padding()
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
