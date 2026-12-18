import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models.dart';

/// Manages the in-memory list of tasks, including edit and undo support.
class TasksNotifier extends Notifier<List<Task>> {
  @override
  List<Task> build() => const [];

  /// Adds a new task to the beginning of the list.
  void addTask({
    required String title,
    String note = '',
    DateTime? dueDate,
  }) {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) return;

    final newTask = Task(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: trimmedTitle,
      note: note.trim(),
      dueDate: dueDate,
    );

    state = [newTask, ...state];
  }

  /// Updates an existing task by [id].
  void updateTask({
    required String id,
    required String title,
    String note = '',
    DateTime? dueDate,
    bool clearDueDate = false,
  }) {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) return;

    state = [
      for (final task in state)
        if (task.id == id)
          task.copyWith(
            title: trimmedTitle,
            note: note.trim(),
            dueDate: dueDate,
            clearDueDate: clearDueDate,
          )
        else
          task,
    ];
  }

  /// Toggles the completion status of the task with [id].
  void toggleTaskCompletion(String id) {
    state = [
      for (final task in state)
        if (task.id == id)
          task.copyWith(isCompleted: !task.isCompleted)
        else
          task,
    ];
  }

  /// Removes the task with [id] and returns its previous index and value for undo.
  ({Task task, int index})? deleteTask(String id) {
    final index = state.indexWhere((task) => task.id == id);
    if (index == -1) return null;
    final removed = state[index];
    state = [
      ...state.sublist(0, index),
      ...state.sublist(index + 1),
    ];
    return (task: removed, index: index);
  }

  /// Restores a previously deleted [task] at [index].
  void restoreTask(Task task, int index) {
    if (state.any((t) => t.id == task.id)) return;
    final clampedIndex = index.clamp(0, state.length);
    state = [
      ...state.sublist(0, clampedIndex),
      task,
      ...state.sublist(clampedIndex),
    ];
  }
}

final tasksProvider = NotifierProvider<TasksNotifier, List<Task>>(
  TasksNotifier.new,
);
