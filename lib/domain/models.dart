/// Represents a single to-do task in the application.
class Task {
  const Task({
    required this.id,
    required this.title,
    this.note = '',
    this.dueDate,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String note;
  final DateTime? dueDate;
  final bool isCompleted;

  Task copyWith({
    String? id,
    String? title,
    String? note,
    DateTime? dueDate,
    bool clearDueDate = false,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      note: note ?? this.note,
      dueDate: clearDueDate ? null : (dueDate ?? this.dueDate),
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
