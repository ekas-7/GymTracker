import SwiftUI
import SwiftData

@main
struct GymTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Today", systemImage: "figure.strengthtraining.traditional") { TodayView() }
                Tab("History", systemImage: "chart.line.uptrend.xyaxis") { HistoryView() }
            }
            .preferredColorScheme(.dark)
        }
        .modelContainer(for: SetLog.self)
    }
}
