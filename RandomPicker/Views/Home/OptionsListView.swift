import SwiftUI

struct OptionsListView: View {
    @Binding var options: [Option]
    var onDelete: (IndexSet) -> Void

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 8) {
                ForEach(options) { option in
                    HStack {
                        Text(option.text)
                            .font(.body)
                            .foregroundColor(AdaptiveColors().text)

                        Spacer()

                        Image(systemName: "line.3.horizontal")
                            .foregroundColor(AdaptiveColors().textSecondary)
                    }
                    .padding()
                    .background(AdaptiveColors().card)
                    .cornerRadius(10)
                    .shadow(color: .black.opacity(0.03), radius: 2, x: 0, y: 1)
                }
                .onDelete(perform: onDelete)
            }
        }
    }
}

#Preview {
    OptionsListView(
        options: .constant([
            Option(text: "Option 1"),
            Option(text: "Option 2"),
            Option(text: "Option 3")
        ]),
        onDelete: { _ in }
    )
    .padding()
}