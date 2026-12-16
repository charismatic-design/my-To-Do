# Flutter To-Do List Assignment 1

A beginner-friendly To-Do List mobile application built with Flutter, `flutter_riverpod`, and `go_router`, following the folder structure and conventions of `Yonas-T/bits-ride-demo`.

## Features

- **Home Screen (`My Tasks`)**: Displays all tasks in a dark minimalist layout, with newest tasks at the top and an empty-state view when no tasks exist.
- **Create Task**: Modal bottom sheet with required title validation and optional multiline description.
- **Complete / Incomplete Toggle**: Checkbox interaction with strikethrough title styling and muted surface contrast.
- **Delete Task**: Immediate removal from the in-memory list.
- **Task Details Screen**: Navigated via `GoRouter` (`/task/:id`), showing the full title, full description (or fallback label), completion status badge, and back navigation.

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
│               ├── add_task_sheet.dart
│               └── task_card.dart
└── main.dart
```

## Conceptual Note: Local Persistence with `shared_preferences`

> **Note:** This assignment intentionally uses **in-memory state only**—tasks are cleared when the app restarts. The section below is conceptual documentation only.

1. **What `shared_preferences` is:**
   `shared_preferences` is a lightweight Flutter plugin that wraps platform-specific key-value storage (`UserDefaults` on iOS/macOS and `SharedPreferences` on Android) for persisting small amounts of simple data (strings, booleans, numbers, or string lists) across app launches.

2. **How it could be used to store tasks locally:**
   Each `Task` object could be converted to a `Map<String, dynamic>` (e.g., via `toJson()`), and the entire `List<Task>` could be encoded into a JSON string using `jsonEncode(...)` from `dart:convert`. That JSON string could then be saved under a key such as `'tasks'` using `prefs.setString('tasks', jsonString)` whenever a task is added, toggled, or deleted.

3. **How tasks could be loaded when the application starts:**
   On app startup (for example, inside an initialization method or `FutureProvider` / async `Notifier`), the app would call `SharedPreferences.getInstance()`, read `prefs.getString('tasks')`, decode the JSON string with `jsonDecode(...)`, and map each item back into a `Task` instance via `Task.fromJson(...)` to populate the initial Riverpod state.
