import SwiftUI
import SwiftData

struct ExerciseView: View {
    let exercise: Exercise

    @Environment(\.modelContext) private var context
    @Query private var logs: [SetLog]
    @State private var weight: Double?
    @State private var reps = 0
    @State private var showVideo = false
    @FocusState private var typing: Bool

    init(exercise: Exercise) {
        self.exercise = exercise
        let name = exercise.name
        _logs = Query(filter: #Predicate<SetLog> { $0.exercise == name }, sort: \SetLog.date)
    }

    private var today: [SetLog] { logs.filter { Calendar.current.isDateInToday($0.date) } }

    /// Sets from the most recent session before today.
    private var lastSession: [SetLog] {
        let past = logs.filter { !Calendar.current.isDateInToday($0.date) }
        guard let latest = past.last?.date else { return [] }
        return past.filter { Calendar.current.isDate($0.date, inSameDayAs: latest) }
    }

    /// Double progression: add weight once every planned set reaches the top of the rep range.
    private var readyToProgress: Bool {
        lastSession.count >= exercise.sets && lastSession.allSatisfy { $0.reps >= exercise.reps.upperBound }
    }

    var body: some View {
        List {
            if let animation = ExerciseAnimation.url(for: exercise) {
                Section {
                    ExerciseAnimation(url: animation)
                        .frame(maxWidth: .infinity)
                        .frame(height: 240)
                        .listRowInsets(EdgeInsets())
                        .listRowBackground(Color.white)
                        .accessibilityLabel("\(exercise.name) animation")
                }
            }

            Section {
                LabeledContent("Target", value: exercise.prescription)
                LabeledContent("Focus", value: exercise.target)
                if let videoID = exercise.videoID {
                    Button {
                        showVideo.toggle()
                    } label: {
                        Label(showVideo ? "Hide form video" : "Watch form video",
                              systemImage: showVideo ? "chevron.up" : "play.rectangle")
                    }
                    if showVideo {
                        YouTubePlayer(videoID: videoID)
                            .aspectRatio(16 / 9, contentMode: .fit)
                            .listRowInsets(EdgeInsets())
                    }
                }
                if showVideo || exercise.videoID == nil {
                    Link(destination: exercise.demoURL) {
                        Label("Open in YouTube", systemImage: "arrow.up.right.square")
                    }
                }
            }

            Section("Muscles worked") {
                MuscleMap(primary: exercise.primaryMuscles, secondary: exercise.secondaryMuscles)
            }

            Section("Log set \(today.count + 1)") {
                HStack {
                    Text("Weight (kg)")
                    Spacer()
                    TextField("0", value: $weight, format: .number)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .focused($typing)
                        // Typing replaces the old number instead of adding digits to it.
                        .onReceive(NotificationCenter.default.publisher(for: UITextField.textDidBeginEditingNotification)) { note in
                            let field = note.object as? UITextField
                            DispatchQueue.main.async { field?.selectAll(nil) }
                        }
                        .accessibilityIdentifier("weight")
                }
                Stepper("Reps: \(reps)", value: $reps, in: 0...100)
                Button("Save set", action: save)
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .disabled(reps == 0 || (weight ?? 0) < 0)
            }

            if !today.isEmpty {
                Section("Today") {
                    ForEach(Array(today.enumerated()), id: \.element.persistentModelID) { index, log in
                        setRow(index + 1, log)
                    }
                    .onDelete { offsets in offsets.map { today[$0] }.forEach(context.delete) }
                }
            }

            if !lastSession.isEmpty {
                Section {
                    ForEach(Array(lastSession.enumerated()), id: \.element.persistentModelID) { index, log in
                        setRow(index + 1, log)
                    }
                } header: {
                    Text("Last time")
                } footer: {
                    if readyToProgress {
                        Text("You hit the top of the rep range on every set. Add a little weight today.")
                    }
                }
            }
        }
        .navigationTitle(exercise.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { typing = false }
            }
        }
        .onAppear {
            let previous = today.last ?? lastSession.first
            weight = previous?.weight
            reps = previous?.reps ?? exercise.reps.lowerBound
        }
    }

    private func setRow(_ number: Int, _ log: SetLog) -> some View {
        LabeledContent("Set \(number)", value: "\(log.weight.weightText) kg × \(log.reps)")
            .monospacedDigit()
    }

    private func save() {
        typing = false
        context.insert(SetLog(exercise: exercise.name, weight: weight ?? 0, reps: reps))
    }
}
