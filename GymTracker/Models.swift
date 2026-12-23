import Foundation
import SwiftData

struct Exercise: Identifiable, Hashable {
    let name: String
    /// The part of the muscle this exercise is chosen for.
    let target: String
    let sets: Int
    let reps: ClosedRange<Int>
    var videoURL: String? = nil

    var id: String { name }

    var prescription: String { "\(sets) × \(reps.lowerBound)–\(reps.upperBound)" }

    /// The YouTube ID of the researched video, used to play it inside the app.
    var videoID: String? {
        videoURL.flatMap { URLComponents(string: $0)?.queryItems?.first { $0.name == "v" }?.value }
    }

    /// The researched demo video, or a YouTube search when none has been verified.
    var demoURL: URL {
        if let videoURL, let url = URL(string: videoURL) { return url }
        var search = URLComponents(string: "https://www.youtube.com/results")!
        search.queryItems = [URLQueryItem(name: "search_query", value: "\(name) proper form")]
        return search.url!
    }
}

struct Workout: Identifiable, Hashable {
    let title: String
    let exercises: [Exercise]

    var id: String { title }
    var totalSets: Int { exercises.reduce(0) { $0 + $1.sets } }
}

struct ScheduledDay: Identifiable, Hashable {
    /// Calendar weekday: 1 is Sunday, 2 is Monday.
    let weekday: Int
    let workout: Workout?

    var id: Int { weekday }
    var shortName: String { Calendar.current.shortWeekdaySymbols[weekday - 1] }
}

enum PlanKind: Int, CaseIterable, Identifiable {
    case fourDay = 4
    case sixDay = 6

    var id: Int { rawValue }
    var label: String { "\(rawValue) days" }
}

@Model
final class SetLog {
    var exercise: String
    var weight: Double
    var reps: Int
    var date: Date

    init(exercise: String, weight: Double, reps: Int, date: Date = .now) {
        self.exercise = exercise
        self.weight = weight
        self.reps = reps
        self.date = date
    }
}

extension Double {
    var weightText: String { formatted(.number.precision(.fractionLength(0...2))) }
}
