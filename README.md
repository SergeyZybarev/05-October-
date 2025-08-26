# Daily Meditation – SwiftUI (iOS)

A simple, focused daily meditation app built with SwiftUI. It includes a Today screen, a library of sessions, a session timer with breath cues (inhale/hold/exhale), streak tracking, and local daily reminders.

## Requirements
- Xcode 15+
- iOS 15.0+

## Getting Started
1. Open Xcode and create a new iOS App project named `DailyMeditation` using SwiftUI and Swift.
2. In the Project navigator, create a group `MeditationApp` and add the files from this repository's `MeditationApp` folder into your project (ensure "Copy items if needed" is checked).
3. Replace the default `App` file with `MeditationApp.swift` from this repo.
4. Build and run on an iPhone 13 simulator or device (iOS 15+).

## Features
- Today: quick start recommended session
- Library: curated sample meditations
- Session: animated breath cues and timer
- Progress: current and longest streaks
- Reminders: daily local notification at your chosen time
- Settings: reminder time and haptics toggle

## Notes
- Local notifications require the app to request permission on first launch (prompt appears in-app).
- Streaks are calculated from completion dates and stored locally via `UserDefaults`.
- Haptics can be toggled in Settings.

## Folder Structure
- MeditationApp/
  - App entry and theme
  - Models
  - ViewModels
  - Services
  - Persistence
  - Views

## Privacy
This sample stores minimal data locally on-device. No network calls are performed.

## License
MIT