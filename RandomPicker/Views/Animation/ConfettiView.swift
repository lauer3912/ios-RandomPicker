import SwiftUI

struct ConfettiView: View {
    @State private var particles: [ConfettiParticle] = []

    var body: some View {
        GeometryReader { geometry in
            ForEach(particles) { particle in
                ConfettiPiece(particle: particle)
            }
            .onAppear {
                createParticles(in: geometry.size)
            }
        }
    }

    private func createParticles(in size: CGSize) {
        let colors: [Color] = [
            ThemeManager.Colors.primary,
            ThemeManager.Colors.secondary,
            ThemeManager.Colors.accent,
            .pink,
            .green,
            .orange
        ]

        particles = (0..<50).map { _ in
            ConfettiParticle(
                id: UUID(),
                color: colors.randomElement()!,
                x: CGFloat.random(in: 0...size.width),
                startY: -20,
                endY: size.height + 20,
                rotation: Double.random(in: 0...360),
                scale: CGFloat.random(in: 0.5...1.2),
                duration: Double.random(in: 2...3.5),
                delay: Double.random(in: 0...0.5)
            )
        }
    }
}

struct ConfettiParticle: Identifiable {
    let id: UUID
    let color: Color
    let x: CGFloat
    let startY: CGFloat
    let endY: CGFloat
    let rotation: Double
    let scale: CGFloat
    let duration: Double
    let delay: Double
}

struct ConfettiPiece: View {
    let particle: ConfettiParticle

    @State private var yOffset: CGFloat = 0
    @State private var opacity: Double = 1
    @State private var currentRotation: Double = 0

    var body: some View {
        Rectangle()
            .fill(particle.color)
            .frame(width: 10 * particle.scale, height: 16 * particle.scale)
            .cornerRadius(2)
            .rotationEffect(.degrees(currentRotation))
            .position(x: particle.x + sin(yOffset / 30) * 20, y: particle.startY + yOffset)
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeIn(duration: particle.duration).delay(particle.delay)) {
                    yOffset = particle.endY - particle.startY
                    currentRotation = particle.rotation + 720
                }
                withAnimation(.easeIn(duration: 0.5).delay(particle.delay + particle.duration - 0.5)) {
                    opacity = 0
                }
            }
    }
}

#Preview {
    ConfettiView()
        .background(Color.black.opacity(0.6))
}