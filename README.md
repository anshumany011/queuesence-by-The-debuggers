# QueueSense
Smart Queues. Smarter Campus. Join college counters from your phone, get a token and see your wait.

## Run
Needs the Flutter SDK (3.19 or newer) and an internet connection (for the Figtree font).

    flutter create .     # generates android/, ios/, web/ folders
    flutter pub get
    flutter run          # or: flutter run -d chrome

## Structure
    lib/main.dart, lib/theme.dart
    lib/data/store.dart      dummy queue data and logic
    lib/screens/             welcome, auth, home_shell, dashboard (service selection),
                             my_queue, notifications, profile, admin
    assets/images/           photos cropped from the app screenshots

## About this code
The UI was designed in FlutterFlow AI. This Flutter code was recreated from screenshots using Claude (AI).
It is a frontend demo: no real authentication or backend, and data resets on restart.
