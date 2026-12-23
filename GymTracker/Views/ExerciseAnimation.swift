import SwiftUI
import ImageIO

/// Plays the looping animation for an exercise, when one is bundled.
///
/// Animations are licensed files that live in `GymTracker/Animations/`, named after the
/// exercise (`Pull-Up.webp`). Git ignores that folder, so a fresh clone has none.
struct ExerciseAnimation: UIViewRepresentable {
    let url: URL

    static func url(for exercise: Exercise) -> URL? {
        Bundle.main.url(forResource: exercise.name, withExtension: "webp")
    }

    func makeUIView(context: Context) -> UIImageView {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        view.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        view.setContentCompressionResistancePriority(.defaultLow, for: .vertical)
        Task {
            view.image = await Task.detached { Self.load(url) }.value
        }
        return view
    }

    func updateUIView(_ view: UIImageView, context: Context) {}

    /// Decodes every frame at a reduced size to keep memory down.
    private nonisolated static func load(_ url: URL) -> UIImage? {
        guard let source = CGImageSourceCreateWithURL(url as CFURL, nil) else { return nil }
        let options = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceThumbnailMaxPixelSize: 480,
        ] as CFDictionary

        let tick = 0.05
        var frames: [UIImage] = []
        var ticks = 0
        for index in 0..<CGImageSourceGetCount(source) {
            guard let image = CGImageSourceCreateThumbnailAtIndex(source, index, options) else { continue }
            let properties = CGImageSourceCopyPropertiesAtIndex(source, index, nil) as? [CFString: Any]
            let webP = properties?[kCGImagePropertyWebPDictionary] as? [CFString: Any]
            let delay = webP?[kCGImagePropertyWebPUnclampedDelayTime] as? Double ?? tick
            // UIImage gives every frame equal time, so a longer hold repeats its frame.
            let repeats = max(1, Int((delay / tick).rounded()))
            frames += Array(repeating: UIImage(cgImage: image), count: repeats)
            ticks += repeats
        }
        return frames.count > 1 ? UIImage.animatedImage(with: frames, duration: Double(ticks) * tick) : frames.first
    }
}
