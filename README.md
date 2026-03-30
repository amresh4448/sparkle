# sparkle

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Sparkle - Mobile Health App

# A Flutter MVP that lets a user manage their own and a dependent's health in one place. Built for the Zoom My Life assignment. The goal was a tight, working end-to-end experience over feature breadth — so I picked a small feature set and made sure each one actually works rather than stubbing everything out.


## Tech Stack

- Flutter
- Dart
- Firebase Auth
- Cloud Firestore
- GetX (State Management)

## Architecture

I went with a feature-first clean architecture — each feature (auth, profile, records, reminders, insights, home) is a self-contained folder with its own data, domain, and presentation layers. The rule I followed: the presentation layer never touches Firebase directly, and the domain layer has zero Flutter imports.

## Flutter + GetX + Firebase — feature-first clean architecture.
## Each feature (auth, profile, records, reminders, insights, home) is a self-contained folder with three layers:

lib/features/
├── data/
│   ├── datasource/    
│   ├── models/       
│   └── repository/   
├── domain/
│   └── repositories/   
└── presentation/
    ├── bindings/     
    ├── controllers/    
    └── screens/       
