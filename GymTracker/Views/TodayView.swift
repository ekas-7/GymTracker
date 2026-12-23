import SwiftUI
import SwiftData

struct TodayView: View {
    @AppStorage("planDays") private var planDays = PlanKind.sixDay.rawValue
    @State private var selectedWeekday = Calendar.current.component(.weekday, from: .now)
    @Query private var logs: [SetLog]
    /// When the cardio finisher was last ticked off.
    @AppStorage("cardioDoneAt") private var cardioDoneAt = 0.0

    private var week: [ScheduledDay] { Plans.week(PlanKind(rawValue: planDays) ?? .sixDay) }
    private var day: ScheduledDay { week.first { $0.weekday == selectedWeekday } ?? week[0] }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Picker("Days per week", selection: $planDays) {
                        ForEach(PlanKind.allCases) { Text($0.label).tag($0.rawValue) }
                    }
                    .pickerStyle(.segmented)
                    weekStrip
                }
                .listRowBackground(Color.clear)
                .listRowSeparator(.hidden)
                .listRowInsets(EdgeInsets(top: 4, leading: 0, bottom: 4, trailing: 0))

                if let workout = day.workout {
                    Section("\(workout.exercises.count) exercises · \(workout.totalSets) sets") {
                        ForEach(workout.exercises) { exercise in
                            NavigationLink(value: exercise) { row(exercise) }
                        }
                    }
                    Section("Finisher") { cardioRow }
                } else {
                    ContentUnavailableView("Rest day", systemImage: "bed.double",
                                           description: Text("Pick another day above if you want to train."))
                        .listRowBackground(Color.clear)
                }
            }
            .navigationTitle(day.workout?.title ?? "Rest")
            .navigationDestination(for: Exercise.self) { ExerciseView(exercise: $0) }
        }
    }

    /// Can only be ticked on the day itself, so browsing the week doesn't mark it.
    private var cardioRow: some View {
        let isToday = selectedWeekday == Calendar.current.component(.weekday, from: .now)
        let done = isToday && Calendar.current.isDateInToday(Date(timeIntervalSinceReferenceDate: cardioDoneAt))
        return Button {
            cardioDoneAt = done ? 0 : Date.now.timeIntervalSinceReferenceDate
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    Text("Cardio").font(.body.weight(.medium))
                    Text("20 min · Incline walk or cycling")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                if isToday {
                    Image(systemName: done ? "checkmark.circle.fill" : "circle")
                        .font(.title3)
                        .foregroundStyle(done ? Color.accentColor : .secondary)
                }
            }
            .padding(.vertical, 4)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(!isToday)
    }

    private var weekStrip: some View {
        HStack(spacing: 6) {
            ForEach(week) { item in
                Button {
                    selectedWeekday = item.weekday
                } label: {
                    VStack(spacing: 6) {
                        Text(item.shortName).font(.caption.weight(.medium))
                        Circle()
                            .frame(width: 5, height: 5)
                            .opacity(item.workout == nil ? 0 : 1)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .foregroundStyle(item.weekday == selectedWeekday ? Color.black : .secondary)
                    .background(item.weekday == selectedWeekday ? Color.accentColor : Color(.secondarySystemBackground),
                                in: RoundedRectangle(cornerRadius: 10))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func row(_ exercise: Exercise) -> some View {
        let done = logs.filter { $0.exercise == exercise.name && Calendar.current.isDateInToday($0.date) }.count
        return HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text(exercise.name).font(.body.weight(.medium))
                Text("\(exercise.prescription) · \(exercise.target)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            if done >= exercise.sets {
                Image(systemName: "checkmark.circle.fill").foregroundStyle(Color.accentColor)
            } else if done > 0 {
                Text("\(done)/\(exercise.sets)").font(.caption.monospacedDigit()).foregroundStyle(Color.accentColor)
            }
        }
        .padding(.vertical, 4)
    }
}
