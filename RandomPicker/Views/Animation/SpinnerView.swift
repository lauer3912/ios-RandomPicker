import SwiftUI

struct SpinnerView: View {
    let options: [String]

    @State private var rotation: Double = 0
    @State private var isSpinning = false

    var body: some View {
        ZStack {
            // Wheel
            WheelShape(options: options)
                .rotationEffect(.degrees(rotation))
                .frame(width: 280, height: 280)

            // Center circle
            Circle()
                .fill(ThemeManager.Colors.primary)
                .frame(width: 60, height: 60)
                .overlay(
                    Text("PICK")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                )

            // Pointer
            VStack {
                Image(systemName: "arrowtriangle.down.fill")
                    .font(.system(size: 24))
                    .foregroundColor(ThemeManager.Colors.accent)
                Spacer()
            }
            .frame(height: 300)
        }
        .onAppear {
            startSpinning()
        }
    }

    private func startSpinning() {
        isSpinning = true
        let fullRotations = 5 + Double(options.count)
        let targetRotation = fullRotations * 360

        withAnimation(.easeOut(duration: 4)) {
            rotation = targetRotation
        }
    }
}

struct WheelShape: View {
    let options: [String]

    var body: some View {
        GeometryReader { geometry in
            let center = CGPoint(x: geometry.size.width / 2, y: geometry.size.height / 2)
            let radius = min(geometry.size.width, geometry.size.height) / 2
            let sliceAngle = 360.0 / Double(options.count)

            ZStack {
                ForEach(0..<options.count, id: \.self) { index in
                    let startAngle = Double(index) * sliceAngle - 90
                    let endAngle = startAngle + sliceAngle

                    Path { path in
                        path.move(to: center)
                        path.addArc(
                            center: center,
                            radius: radius,
                            startAngle: .degrees(startAngle),
                            endAngle: .degrees(endAngle),
                            clockwise: false
                        )
                        path.closeSubpath()
                    }
                    .fill(ThemeManager.Colors.wheelColors[index % ThemeManager.Colors.wheelColors.count])

                    // Text
                    Text(options[index])
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.white)
                        .rotationEffect(.degrees(startAngle + sliceAngle / 2))
                        .offset(y: -radius * 0.6)
                        .position(x: center.x, y: center.y)
                }

                // Outer ring
                Circle()
                    .stroke(ThemeManager.Colors.primary, lineWidth: 6)
                    .frame(width: radius * 2, height: radius * 2)
            }
        }
    }
}

#Preview {
    SpinnerView(options: ["Pizza 🍕", "Sushi 🍣", "Tacos 🌮", "Burger 🍔", "Pasta 🍝"])
        .padding()
        .background(Color.gray.opacity(0.2))
}