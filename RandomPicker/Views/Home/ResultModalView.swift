import SwiftUI

struct ResultModalView: View {
    let result: String
    var onDismiss: () -> Void

    @State private var showConfetti = false

    var body: some View {
        ZStack {
            // Semi-transparent background
            Color.black.opacity(0.6)
                .ignoresSafeArea()
                .onTapGesture {
                    onDismiss()
                }

            // Confetti
            if showConfetti {
                ConfettiView()
                    .ignoresSafeArea()
            }

            // Result card
            VStack(spacing: 24) {
                Text("The winner is...")
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.8))

                Text(result)
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding()
                    .background(
                        LinearGradient(
                            colors: [ThemeManager.Colors.primary, ThemeManager.Colors.secondary],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .cornerRadius(20)

                Button(action: {
                    UIPasteboard.general.string = result
                }) {
                    Label("Copy to Clipboard", systemImage: "doc.on.doc")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.8))
                }

                Text("Tap anywhere to dismiss")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.5))
            }
            .padding(32)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.5)) {
                showConfetti = true
            }
        }
    }
}

#Preview {
    ResultModalView(result: "Pizza 🍕") {}
}