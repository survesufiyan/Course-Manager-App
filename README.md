# Course Manager App

A Flutter mobile app to manage courses, offline-friendly with Hive and provider state management.

## Features
- Add/Edit/Delete Categories & Courses
- Offline storage with Hive
- Search & Filter courses
- Mark courses as completed
- Professional UI with loading & empty states

## Setup
1. Clone the repo
2. Run `flutter pub get`
3. Run `flutter pub run build_runner build --delete-conflicting-outputs`
4. Start the mock API: `json-server --watch db.json --port 3000`
5. Run the app: `flutter run`

## Folder Structure
- lib/models: Category & Course models
- lib/providers: CategoryProvider for state management
- lib/screens: Home & Course List screens
- lib/data: Repositories & datasources (API/Hive)

## Notes
- Works offline
- Courses score calculated as `score = title.length * lessons`

build folder
build\app\outputs\flutter-apk\app-release.apk
