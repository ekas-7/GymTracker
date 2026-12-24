import Foundation

/// Body-part split. Six days trains each muscle twice a week; four days is mostly once a week.
/// Volume aims for roughly 10–20 hard sets per muscle per week, counting indirect work.
enum Plans {
    static func week(_ kind: PlanKind) -> [ScheduledDay] {
        let schedule: [Int: Workout] = switch kind {
        case .sixDay:
            [2: chestTricepsA, 3: backBicepsA, 4: legsShouldersA,
             5: chestTricepsB, 6: backBicepsB, 7: legsShouldersB]
        case .fourDay:
            [2: chestTriceps, 3: backBiceps, 5: legs, 6: shouldersArms]
        }
        // Monday first, Sunday last.
        return [2, 3, 4, 5, 6, 7, 1].map { ScheduledDay(weekday: $0, workout: schedule[$0]) }
    }

    // MARK: Six days

    private static let chestTricepsA = Workout(title: "Chest & Triceps A", exercises: [
        .benchPress(3), .inclineDumbbellPress(3), .pecDeckFly(2), .overheadExtension(3), .pushdown(3),
    ])
    private static let backBicepsA = Workout(title: "Back & Biceps A", exercises: [
        .pullUp(3), .chestSupportedRow(3), .backExtension(2), .facePull(3), .inclineCurl(3), .hammerCurl(2),
    ])
    private static let legsShouldersA = Workout(title: "Legs & Shoulders A", exercises: [
        .backSquat(3), .hackSquat(3), .romanianDeadlift(3), .seatedLegCurl(2), .legExtension(2), .standingCalfRaise(3),
        .shoulderPress(3), .lateralRaise(3), .cableCrunch(2),
    ])
    private static let chestTricepsB = Workout(title: "Chest & Triceps B", exercises: [
        .inclineBarbellPress(3), .machineChestPress(3), .chestDip(3), .pecDeckFly(2), .overheadExtension(3), .pushdown(3),
    ])
    private static let backBicepsB = Workout(title: "Back & Biceps B", exercises: [
        .latPulldown(3), .cableRow(3), .shrug(2), .reverseFly(3), .preacherCurl(3), .reverseCurl(2),
    ])
    private static let legsShouldersB = Workout(title: "Legs & Shoulders B", exercises: [
        .backSquat(3), .splitSquat(3), .hipThrust(3), .seatedLegCurl(3), .legExtension(2), .hipAbduction(2),
        .smithCalfRaise(3), .lateralRaise(3), .hangingLegRaise(2),
    ])

    // MARK: Four days

    private static let chestTriceps = Workout(title: "Chest & Triceps", exercises: [
        .benchPress(4), .inclineDumbbellPress(4), .chestDip(3), .pecDeckFly(3), .overheadExtension(3), .pushdown(3),
    ])
    private static let backBiceps = Workout(title: "Back & Biceps", exercises: [
        .pullUp(4), .chestSupportedRow(4), .latPulldown(3), .shrug(2), .inclineCurl(3), .hammerCurl(3),
    ])
    private static let legs = Workout(title: "Legs & Abs", exercises: [
        .backSquat(3), .hackSquat(4), .romanianDeadlift(3), .seatedLegCurl(3), .legExtension(3), .hipAbduction(2),
        .standingCalfRaise(4), .cableCrunch(3),
    ])
    private static let shouldersArms = Workout(title: "Shoulders & Arms", exercises: [
        .shoulderPress(4), .lateralRaise(4), .reverseFly(4), .preacherCurl(3), .reverseCurl(2),
        .overheadExtension(3), .hangingLegRaise(2),
    ])
}

private extension Exercise {
    // Chest and triceps
    static func benchPress(_ sets: Int) -> Exercise { .init(name: "Barbell Bench Press", target: "Mid chest", sets: sets, reps: 6...10, videoURL: "https://www.youtube.com/watch?v=Ch456viTiZQ") }
    static func inclineBarbellPress(_ sets: Int) -> Exercise { .init(name: "Incline Barbell Press", target: "Upper chest", sets: sets, reps: 6...10, videoURL: "https://www.youtube.com/watch?v=_aJHyS_JAaY") }
    static func inclineDumbbellPress(_ sets: Int) -> Exercise { .init(name: "Incline Dumbbell Press", target: "Upper chest", sets: sets, reps: 8...12, videoURL: "https://www.youtube.com/watch?v=OC7Qs_SAO2E") }
    static func machineChestPress(_ sets: Int) -> Exercise { .init(name: "Machine Chest Press", target: "Mid and lower chest", sets: sets, reps: 8...12, videoURL: "https://www.youtube.com/watch?v=B-zyH8OTlsg") }
    static func chestDip(_ sets: Int) -> Exercise { .init(name: "Chest Dip", target: "Lower chest, triceps", sets: sets, reps: 6...10, videoURL: "https://www.youtube.com/watch?v=yN6Q1UI_xkE") }
    static func pecDeckFly(_ sets: Int) -> Exercise { .init(name: "Pec Deck Fly", target: "Chest, stretched", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=10hg4LAa7UQ") }
    static func overheadExtension(_ sets: Int) -> Exercise { .init(name: "Overhead Cable Extension", target: "Triceps long head", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=hzALkeq748Y") }
    static func pushdown(_ sets: Int) -> Exercise { .init(name: "Triceps Pushdown", target: "Triceps side heads", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=vPeQu_L-1n0") }

    // Back and biceps
    static func pullUp(_ sets: Int) -> Exercise { .init(name: "Pull-Up", target: "Lats", sets: sets, reps: 6...10, videoURL: "https://www.youtube.com/watch?v=8XrB3eV3_ZE") }
    static func latPulldown(_ sets: Int) -> Exercise { .init(name: "Lat Pulldown", target: "Lats", sets: sets, reps: 8...12, videoURL: "https://www.youtube.com/watch?v=O94yEoGXtBY") }
    static func chestSupportedRow(_ sets: Int) -> Exercise { .init(name: "Chest-Supported Row", target: "Upper and mid back", sets: sets, reps: 8...12, videoURL: "https://www.youtube.com/watch?v=ro2vfHfD0DQ") }
    static func cableRow(_ sets: Int) -> Exercise { .init(name: "Seated Cable Row", target: "Mid back", sets: sets, reps: 8...12, videoURL: "https://www.youtube.com/watch?v=21Y2rF23jrM") }
    static func shrug(_ sets: Int) -> Exercise { .init(name: "Dumbbell Shrug", target: "Upper traps", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=zrs4FLeF_-4") }
    static func backExtension(_ sets: Int) -> Exercise { .init(name: "45° Back Extension", target: "Lower back, glutes", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=2zmXmMY_dL4") }
    static func facePull(_ sets: Int) -> Exercise { .init(name: "Face Pull", target: "Rear delts, mid traps", sets: sets, reps: 12...20, videoURL: "https://www.youtube.com/watch?v=7z65m-qWJrA") }
    static func inclineCurl(_ sets: Int) -> Exercise { .init(name: "Incline Dumbbell Curl", target: "Biceps, stretched", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=zg3goGwXNMA") }
    static func preacherCurl(_ sets: Int) -> Exercise { .init(name: "Preacher Curl", target: "Biceps", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=v0ZSDUOrAqE") }
    static func hammerCurl(_ sets: Int) -> Exercise { .init(name: "Hammer Curl", target: "Brachialis, forearms", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=zC3nLlEvin4") }
    static func reverseCurl(_ sets: Int) -> Exercise { .init(name: "Reverse Curl", target: "Forearms, brachialis", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=10AFVfSUzsU") }

    // Shoulders
    static func shoulderPress(_ sets: Int) -> Exercise { .init(name: "Dumbbell Shoulder Press", target: "Front delts", sets: sets, reps: 6...10, videoURL: "https://www.youtube.com/watch?v=0FuzhFsGgSI") }
    static func lateralRaise(_ sets: Int) -> Exercise { .init(name: "Cable Lateral Raise", target: "Side delts", sets: sets, reps: 12...20, videoURL: "https://www.youtube.com/watch?v=Z5FA9aq3L6A") }
    static func reverseFly(_ sets: Int) -> Exercise { .init(name: "Reverse Pec Deck", target: "Rear delts", sets: sets, reps: 12...20, videoURL: "https://www.youtube.com/watch?v=v0rJuhEa59c") }

    // Legs and core
    static func backSquat(_ sets: Int) -> Exercise { .init(name: "Barbell Back Squat", target: "Quads, glutes", sets: sets, reps: 5...8, videoURL: "https://www.youtube.com/watch?v=bEv6CCg2BC8") }
    static func hackSquat(_ sets: Int) -> Exercise { .init(name: "Hack Squat", target: "Quads, glutes, adductors", sets: sets, reps: 6...10, videoURL: "https://www.youtube.com/watch?v=rYgNArpwE7E") }
    static func splitSquat(_ sets: Int) -> Exercise { .init(name: "Bulgarian Split Squat", target: "Quads, glutes", sets: sets, reps: 8...12, videoURL: "https://www.youtube.com/watch?v=2YhcpVkhrH4") }
    static func romanianDeadlift(_ sets: Int) -> Exercise { .init(name: "Romanian Deadlift", target: "Hamstrings, glutes", sets: sets, reps: 6...10, videoURL: "https://www.youtube.com/watch?v=_oyxCn2iSjU") }
    static func hipThrust(_ sets: Int) -> Exercise { .init(name: "Barbell Hip Thrust", target: "Glutes", sets: sets, reps: 8...12, videoURL: "https://www.youtube.com/watch?v=qFxTNOiQIAU") }
    static func seatedLegCurl(_ sets: Int) -> Exercise { .init(name: "Seated Leg Curl", target: "Hamstrings, stretched", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=Z5pRnXaCjpM") }
    static func legExtension(_ sets: Int) -> Exercise { .init(name: "Leg Extension", target: "Front of quads", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=d3d2yz7V26c") }
    static func hipAbduction(_ sets: Int) -> Exercise { .init(name: "Hip Abduction Machine", target: "Side glutes", sets: sets, reps: 12...20, videoURL: "https://www.youtube.com/watch?v=nFFNEfdCQ20") }
    static func standingCalfRaise(_ sets: Int) -> Exercise { .init(name: "Standing Calf Raise", target: "Calves", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=ndQc4mz4mBU") }
    static func smithCalfRaise(_ sets: Int) -> Exercise { .init(name: "Smith Calf Raise", target: "Calves", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=1lKjFPrYqf0") }
    static func cableCrunch(_ sets: Int) -> Exercise { .init(name: "Cable Crunch", target: "Abs", sets: sets, reps: 10...15, videoURL: "https://www.youtube.com/watch?v=ToJeyhydUxU") }
    static func hangingLegRaise(_ sets: Int) -> Exercise { .init(name: "Hanging Leg Raise", target: "Abs, hip flexors", sets: sets, reps: 8...15, videoURL: "https://www.youtube.com/watch?v=ByPKcOzBH1g") }
}
