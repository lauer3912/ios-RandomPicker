import SwiftUI

struct PickButton: View {
    let canPick: Bool
    let isAnimating: Bool
    let animationType: AppSettings.AnimationType
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: isAnimating ? "hourglass" : animationType.icon)
                    .font(.system(size: 24))

                Text(isAnimating ? "Picking..." : "PICK!")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 60)
            .background(
                LinearGradient(
                    colors: canPick ? [ThemeManager.Colors.primary, ThemeManager.Colors.secondary] : [Color.gray],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(16)
            .shadow(color: canPick ? ThemeManager.Colors.primary.opacity(0.4) : .clear, radius: 8, x: 0, y: 4)
        }
        .disabled(!canPick)
        .scaleEffect(isAnimating ? 0.98 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isAnimating)
    }
}

#Preview {
    VStack(spacing: 20) {
        PickButton(canPick: true, isAnimating: false, animationType: .slotMachine, action: {})
        PickButton(canPick: false, isAnimating: false, animationType: .spinner, action: {})
        PickButton(canPick: true, isAnimating: true, animationType: .slotMachine, action: {})
    }
    .padding()
}