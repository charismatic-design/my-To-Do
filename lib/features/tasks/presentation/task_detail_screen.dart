import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import 'tasks_providers.dart';

class TaskDetailScreen extends ConsumerWidget {
  const TaskDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider);
    final taskIndex = tasks.indexWhere((t) => t.id == id);

    if (taskIndex == -1) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () => context.pop(),
          ),
          title: const Text('Task Details'),
        ),
        body: const Center(
          child: Text(
            'Task not found.',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
          ),
        ),
      );
    }

    final task = tasks[taskIndex];
    final isCompleted = task.isCompleted;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        title: const Text('Task Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.l),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border, width: 1),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: (isCompleted ? AppColors.success : AppColors.accent)
                      .withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: (isCompleted ? AppColors.success : AppColors.accent)
                        .withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isCompleted
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      size: 14,
                      color: isCompleted ? AppColors.success : AppColors.accent,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isCompleted ? 'Completed' : 'Pending',
                      style: TextStyle(
                        color:
                            isCompleted ? AppColors.success : AppColors.accent,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.m),
              Text(
                task.title,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  decoration: isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  decorationColor: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.m),
              const Divider(color: AppColors.border, height: 1),
              const SizedBox(height: AppSpacing.m),
              Text(
                task.description.isNotEmpty
                    ? task.description
                    : 'No description provided.',
                style: TextStyle(
                  color: task.description.isNotEmpty
                      ? AppColors.textSecondary
                      : AppColors.textSecondary.withValues(alpha: 0.6),
                  fontSize: 15,
                  height: 1.5,
                  fontStyle: task.description.isNotEmpty
                      ? FontStyle.normal
                      : FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
