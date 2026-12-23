import SwiftUI
import SwiftData
import Charts

struct HistoryView: View {
    @Query(sort: \SetLog.date, order: .reverse) private var logs: [SetLog]

    private var exercises: [String] {
        var seen = Set<String>()
        return logs.map(\.exercise).filter { seen.insert($0).inserted }
    }

    var body: some View {
        NavigationStack {
            List(exercises, id: \.self) { name in
                NavigationLink(name) {
                    ProgressDetailView(name: name, logs: logs.filter { $0.exercise == name })
                }
            }
            .overlay {
                if logs.isEmpty {
                    ContentUnavailableView("No sets yet", systemImage: "chart.line.uptrend.xyaxis",
                                           description: Text("Sets you save show up here."))
                }
            }
            .navigationTitle("History")
        }
    }
}

private struct ProgressDetailView: View {
    let name: String
    let logs: [SetLog]

    private struct Session: Identifiable {
        let day: Date
        let sets: [SetLog]
        var id: Date { day }
        var topWeight: Double { sets.map(\.weight).max() ?? 0 }
    }

    private var sessions: [Session] {
        Dictionary(grouping: logs) { Calendar.current.startOfDay(for: $0.date) }
            .map { Session(day: $0.key, sets: $0.value.sorted { $0.date < $1.date }) }
            .sorted { $0.day > $1.day }
    }

    var body: some View {
        List {
            Section("Top weight (kg)") {
                Chart(sessions) { session in
                    LineMark(x: .value("Date", session.day), y: .value("kg", session.topWeight))
                    PointMark(x: .value("Date", session.day), y: .value("kg", session.topWeight))
                }
                .frame(height: 180)
                .padding(.vertical, 8)
            }
            ForEach(sessions) { session in
                Section(session.day.formatted(date: .abbreviated, time: .omitted)) {
                    ForEach(session.sets) { log in
                        Text("\(log.weight.weightText) kg × \(log.reps)").monospacedDigit()
                    }
                }
            }
        }
        .navigationTitle(name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
