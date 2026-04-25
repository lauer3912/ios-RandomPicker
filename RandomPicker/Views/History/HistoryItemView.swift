import SwiftUI

struct HistoryItemView: View {
    let item: HistoryItem

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Date & time
            HStack {
                Image(systemName: "clock.fill")
                    .font(.caption)
                    .foregroundColor(ThemeManager.Colors.primary)

                Text(item.formattedDate)
                    .font(.caption)
                    .foregroundColor(AdaptiveColors().textSecondary)

                Spacer()

                Image(systemName: item.animationType.icon)
                    .font(.caption)
                    .foregroundColor(AdaptiveColors().textSecondary)
            }

            // Result
            Text(item.result)
                .font(.system(size: 18, weight: .semibold, design: .rounded))
                .foregroundColor(ThemeManager.Colors.primary)

            // Options count
            Text("\(item.options.count) options")
                .font(.caption)
                .foregroundColor(AdaptiveColors().textSecondary)

            // All options preview
            Text(item.options.joined(separator: ", "))
                .font(.caption2)
                .foregroundColor(AdaptiveColors().textSecondary)
                .lineLimit(1)
        }
        .padding()
        .background(AdaptiveColors().card)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

#Preview {
    HistoryItemView(item: HistoryItem(
        options: ["Pizza 🍕", "Sushi 🍣", "Tacos 🌮"],
        result: "Pizza 🍕",
        animationType: .slotMachine
    ))
    .padding()
}