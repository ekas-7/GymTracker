# GymTracker

A minimalist iPhone app (SwiftUI, SwiftData) for following a training split and tracking sets and reps.

- Body-part split, switchable between 6 and 4 days a week
- Today's workout with target sets and rep ranges
- A 20-minute cardio finisher on training days
- Weight and rep logging, with last session's numbers
- Form videos that play inside the app
- A front and back muscle diagram for each exercise
- Progress history per lift

Open `GymTracker.xcodeproj` in Xcode and run on an iPhone running iOS 18 or later.

The plans live in `GymTracker/Plans.swift`.

Exercise animations are optional and not included. To show them, add licensed `.webp` files to `GymTracker/Animations/`, named after the exercise (`Pull-Up.webp`).
