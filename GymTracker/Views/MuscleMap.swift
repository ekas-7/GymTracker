import SwiftUI

/// Front and back figures with the worked muscles lit up.
struct MuscleMap: View {
    let primary: [Muscle]
    let secondary: [Muscle]

    private static let helperColor = Color.accentColor.opacity(0.42)

    var body: some View {
        VStack(spacing: 14) {
            HStack(spacing: 28) {
                figure(Self.front, label: "FRONT")
                figure(Self.back, label: "BACK")
            }
            VStack(spacing: 4) {
                legend(primary, color: .accentColor, title: "Target")
                if !secondary.isEmpty {
                    legend(secondary, color: Self.helperColor, title: "Also works")
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .accessibilityElement(children: .combine)
    }

    private func legend(_ muscles: [Muscle], color: Color, title: String) -> some View {
        HStack(spacing: 6) {
            Circle().fill(color).frame(width: 8, height: 8)
            Text("\(title): \(muscles.map(\.rawValue).joined(separator: ", "))")
        }
        .font(.caption)
        .foregroundStyle(.secondary)
    }

    private func figure(_ parts: [(muscle: Muscle?, path: Path)], label: String) -> some View {
        VStack(spacing: 8) {
            Canvas { context, size in
                context.scaleBy(x: size.width / 200, y: size.height / 440)
                // Draw the left half, then flip it to make the right.
                var mirrored = context
                mirrored.translateBy(x: 200, y: 0)
                mirrored.scaleBy(x: -1, y: 1)
                for half in [context, mirrored] {
                    half.fill(Self.silhouette, with: .color(Color(.systemGray5)))
                    for part in parts {
                        half.fill(part.path, with: .color(color(for: part.muscle)))
                    }
                }
            }
            .frame(width: 118, height: 260)
            Text(label)
                .font(.caption2.weight(.semibold))
                .kerning(1.5)
                .foregroundStyle(.tertiary)
        }
    }

    private func color(for muscle: Muscle?) -> Color {
        guard let muscle else { return Color(.systemGray4) }
        if primary.contains(muscle) { return .accentColor }
        if secondary.contains(muscle) { return Self.helperColor }
        return Color(.systemGray3)
    }

    // MARK: Paths

    private static let silhouette: Path = {
        var shape = path(BodyArt.outline)
        shape.addPath(path(BodyArt.head))
        return shape
    }()

    private static let front = BodyArt.front.map { (muscle: $0.0, path: path($0.1)) }
    private static let back = BodyArt.back.map { (muscle: $0.0, path: path($0.1)) }

    /// Reads the small subset of SVG path data that `BodyArt` uses.
    private static func path(_ data: String) -> Path {
        var path = Path()
        var command: Character = "M"
        var numbers: [CGFloat] = []
        var digits = ""

        func finishNumber() {
            if let value = Double(digits) { numbers.append(value) }
            digits = ""
            let point = { (i: Int) in CGPoint(x: numbers[i], y: numbers[i + 1]) }
            switch (command, numbers.count) {
            case ("M", 2): path.move(to: point(0))
            case ("L", 2): path.addLine(to: point(0))
            case ("C", 6): path.addCurve(to: point(4), control1: point(0), control2: point(2))
            default: return
            }
            numbers = []
        }

        for character in data {
            if character.isNumber || character == "." {
                digits.append(character)
                continue
            }
            if !digits.isEmpty { finishNumber() }
            if character == "Z" { path.closeSubpath() }
            else if character.isLetter { command = character }
        }
        return path
    }
}
