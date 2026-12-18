# Flutter To-Do List Assignment 1

A beginner-friendly To-Do List mobile application built with Flutter, `flutter_riverpod`, and `go_router`, following the folder structure and conventions of `Yonas-T/bits-ride-demo`.

## Features

- **Home Screen (`My Tasks`)**: Displays all tasks in a dark minimalist layout, with newest tasks at the top and an empty-state view with an `Add Task` CTA.
- **Create & Edit Tasks (`/todo/new` & `/todo/:id`)**: Full-screen form with required title validation, optional multiline note, `showDatePicker` due date selection, and a reactive Save button.
- **Complete / Incomplete Toggle**: Checkbox interaction with strikethrough title styling and muted surface contrast.
- **Delete with Undo**: Immediate removal from the in-memory list with a floating `SnackBar` offering an **Undo** action to restore the task at its original position.
- **Not-Found Handling**: Navigating to an invalid or deleted `/todo/:id` displays a clean not-found view with back navigation.

## Routes (`GoRouter`)

- `/` — `HomeScreen`: Main task list, empty-state CTA, and `+` Floating Action Button.
- `/todo/new` — `TaskDetailScreen` (Create mode): Creates a new task and prepends it to the list.
- `/todo/:id` — `TaskDetailScreen` (Edit mode): Edits an existing task's title, note, and due date, or shows a not-found view if the ID does not exist.

## Setup & Running Locally

```zsh
flutter pub get
flutter analyze
flutter test
flutter run
```

## Project Structure

```text
lib/
├── app/
│   ├── router.dart
│   └── theme.dart
├── domain/
│   └── models.dart
├── features/
│   └── tasks/
│       └── presentation/
│           ├── home_screen.dart
│           ├── task_detail_screen.dart
│           ├── tasks_providers.dart
│           └── widgets/
│               └── task_card.dart
└── main.dart
```

## Conceptual Note: Local Persistence with `shared_preferences`

> **Note:** This assignment intentionally uses **in-memory state only**—tasks are cleared when the app restarts. The section below is conceptual documentation only.

1. **What `shared_preferences` is:**
   `shared_preferences` is a lightweight Flutter plugin that wraps platform-specific key-value storage (`UserDefaults` on iOS/macOS and `SharedPreferences` on Android) for persisting small amounts of simple data (strings, booleans, numbers, or string lists) across app launches.

2. **How it could be used to store tasks locally:**
   Each `Task` object could be converted to a `Map<String, dynamic>` (e.g., via `toJson()`), and the entire `List<Task>` could be encoded into a JSON string using `jsonEncode(...)` from `dart:convert`. That JSON string could then be saved under a key such as `'tasks'` using `prefs.setString('tasks', jsonString)` whenever a task is added, updated, toggled, or deleted.

3. **How tasks could be loaded when the application starts:**
   On app startup (for example, inside an initialization method or `FutureProvider` / async `Notifier`), the app would call `SharedPreferences.getInstance()`, read `prefs.getString('tasks')`, decode the JSON string with `jsonDecode(...)`, and map each item back into a `Task` instance via `Task.fromJson(...)` to populate the initial Riverpod state.

## AI Usage Justification

AI assistance was used in this assignment as a structured pair-programming aid to:
- Align the project's folder structure, Riverpod `Notifier` pattern, and `GoRouter` setup with the instructor's `Yonas-T/bits-ride-demo` reference repository.
- Scaffold boilerplate UI components and dark-mode theme tokens while keeping all business logic simple, readable, and free of overengineering.
- Verify code quality with `flutter analyze` and `flutter test` after each feature upgrade.
- Generate the minimalist app logo/icon (`assets/icon/app_icon.png`) with Gemini without text to match the dark theme.
