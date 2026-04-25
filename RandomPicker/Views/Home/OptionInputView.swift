import SwiftUI

struct OptionInputView: View {
    @Binding var inputText: String
    var onAdd: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            TextField("Enter an option...", text: $inputText)
                .textFieldStyle(.plain)
                .padding()
                .background(AdaptiveColors().card)
                .cornerRadius(12)
                .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)

            Button(action: onAdd) {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 44))
                    .foregroundColor(ThemeManager.Colors.primary)
            }
            .disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            .opacity(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 0.5 : 1)
        }
    }
}

#Preview {
    OptionInputView(inputText: .constant("Test"), onAdd: {})
        .padding()
}