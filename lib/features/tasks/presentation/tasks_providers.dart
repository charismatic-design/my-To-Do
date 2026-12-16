import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models.dart';

/// Manages the in-memory list of tasks.
class TasksNotifier extends Notifier<List<Task>> {
  @override
  List<Task> build() => const [];

  /// Adds a new task to the beginning of the list.
  void addTask({required String title, String description = ''}) {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) return;

    final newTask = Task(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: trimmedTitle,
      description: description.trim(),
    );

    state = [newTask, ...state];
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

  /// Removes the task with [id] from the list.
  void deleteTask(String id) {
    state = state.where((task) => task.id != id).toList();
  }
}

final tasksProvider = NotifierProvider<TasksNotifier, List<Task>>(
  TasksNotifier.new,
);
