import Foundation

enum Muscle: String, CaseIterable {
    case chest = "Chest"
    case frontDelts = "Front delts"
    case sideDelts = "Side delts"
    case rearDelts = "Rear delts"
    case biceps = "Biceps"
    case triceps = "Triceps"
    case forearms = "Forearms"
    case abs = "Abs"
    case traps = "Traps"
    case upperBack = "Upper back"
    case lats = "Lats"
    case lowerBack = "Lower back"
    case glutes = "Glutes"
    case sideGlutes = "Side glutes"
    case quads = "Quads"
    case adductors = "Adductors"
    case hamstrings = "Hamstrings"
    case calves = "Calves"
}

extension Exercise {
    /// The muscles the exercise is there to train.
    var primaryMuscles: [Muscle] { muscles.primary }
    /// Muscles that help, and get some work from it.
    var secondaryMuscles: [Muscle] { muscles.secondary }

    private var muscles: (primary: [Muscle], secondary: [Muscle]) {
        switch name {
        case "Barbell Bench Press", "Incline Barbell Press", "Incline Dumbbell Press", "Machine Chest Press":
            ([.chest], [.frontDelts, .triceps])
        case "Chest Dip": ([.chest, .triceps], [.frontDelts])
        case "Pec Deck Fly": ([.chest], [.frontDelts])
        case "Overhead Cable Extension", "Triceps Pushdown": ([.triceps], [])
        case "Pull-Up", "Lat Pulldown": ([.lats], [.biceps, .upperBack])
        case "Chest-Supported Row", "Seated Cable Row": ([.upperBack, .lats], [.biceps, .rearDelts])
        case "Dumbbell Shrug": ([.traps], [.forearms])
        case "45° Back Extension": ([.lowerBack, .glutes], [.hamstrings])
        case "Face Pull": ([.rearDelts], [.traps, .upperBack])
        case "Incline Dumbbell Curl", "Preacher Curl": ([.biceps], [.forearms])
        case "Hammer Curl", "Reverse Curl": ([.forearms], [.biceps])
        case "Dumbbell Shoulder Press": ([.frontDelts], [.sideDelts, .triceps])
        case "Cable Lateral Raise": ([.sideDelts], [.traps])
        case "Reverse Pec Deck": ([.rearDelts], [.upperBack])
        case "Barbell Back Squat": ([.quads, .glutes], [.adductors, .lowerBack])
        case "Hack Squat": ([.quads], [.glutes, .adductors])
        case "Bulgarian Split Squat": ([.quads, .glutes], [.adductors])
        case "Romanian Deadlift": ([.hamstrings, .glutes], [.lowerBack])
        case "Barbell Hip Thrust": ([.glutes], [.hamstrings])
        case "Seated Leg Curl": ([.hamstrings], [.calves])
        case "Leg Extension": ([.quads], [])
        case "Hip Abduction Machine": ([.sideGlutes], [])
        case "Standing Calf Raise", "Smith Calf Raise": ([.calves], [])
        case "Cable Crunch", "Hanging Leg Raise": ([.abs], [])
        default: ([], [])
        }
    }
}
