import SwiftUI

struct SlotMachineView: View {
    let options: [String]

    @State private var reel1Offset: CGFloat = 0
    @State private var reel2Offset: CGFloat = 0
    @State private var reel3Offset: CGFloat = 0
    @State private var isSpinning1 = false
    @State private var isSpinning2 = false
    @State private var isSpinning3 = false

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                SlotReel(options: options, offset: reel1Offset, isSpinning: isSpinning1)
                SlotReel(options: options, offset: reel2Offset, isSpinning: isSpinning2)
                SlotReel(options: options, offset: reel3Offset, isSpinning: isSpinning3)
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.black.opacity(0.8))
            )
        }
        .onAppear {
            startSpinning()
        }
    }

    private func startSpinning() {
        let itemHeight: CGFloat = 50
        let duration1: Double = 1.0
        let duration2: Double = 1.8
        let duration3: Double = 2.5

        // Reel 1 stops first
        isSpinning1 = true
        withAnimation(.linear(duration: duration1)) {
            reel1Offset = itemHeight * CGFloat(options.count * 3)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + duration1) {
            self.isSpinning1 = false
            self.reel1Offset = 0
        }

        // Reel 2 stops second
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            self.isSpinning2 = true
            withAnimation(.linear(duration: duration2 - 0.8)) {
                self.reel2Offset = itemHeight * CGFloat(self.options.count * 4)
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + duration2) {
            self.isSpinning2 = false
            self.reel2Offset = 0
        }

        // Reel 3 stops last
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
            self.isSpinning3 = true
            withAnimation(.linear(duration: duration3 - 1.6)) {
                self.reel3Offset = itemHeight * CGFloat(self.options.count * 5)
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + duration3) {
            self.isSpinning3 = false
            self.reel3Offset = 0
        }
    }
}

struct SlotReel: View {
    let options: [String]
    let offset: CGFloat
    let isSpinning: Bool

    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                ForEach(0..<3, id: \.self) { _ in
                    ForEach(options, id: \.self) { option in
                        Text(option)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: geometry.size.width, height: 50)
                    }
                }
            }
            .offset(y: offset)
        }
        .frame(width: 100, height: 50)
        .clipped()
    }
}

#Preview {
    SlotMachineView(options: ["Pizza 🍕", "Sushi 🍣", "Tacos 🌮", "Burger 🍔"])
        .padding()
        .background(Color.gray.opacity(0.2))
}