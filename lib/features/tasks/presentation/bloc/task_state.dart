import 'package:equatable/equatable.dart';
import '../../domain/entities/task_entity.dart';

abstract class TaskState extends Equatable {
  const TaskState();

  @override
  List<Object?> get props => [];
}

class TaskInitial extends TaskState {}

class TaskLoading extends TaskState {}

class TasksLoaded extends TaskState {
  final List<TaskEntity> tasks;
  final String? filterDateCategory;
  final bool? filterCompleted;

  const TasksLoaded(
      this.tasks, {
        this.filterDateCategory,
        this.filterCompleted,
      });

  List<TaskEntity> get filteredTasks {
    var filtered = tasks;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final weekEnd = today.add(const Duration(days: 7));

    // Apply date filter
    if (filterDateCategory != null) {
      switch (filterDateCategory) {
        case 'Today':
          filtered = filtered.where((task) {
            final taskDate = DateTime(
              task.dueDate.year,
              task.dueDate.month,
              task.dueDate.day,
            );
            return taskDate == today;
          }).toList();
          break;
        case 'Tomorrow':
          filtered = filtered.where((task) {
            final taskDate = DateTime(
              task.dueDate.year,
              task.dueDate.month,
              task.dueDate.day,
            );
            return taskDate == tomorrow;
          }).toList();
          break;
        case 'This week':
          filtered = filtered.where((task) {
            final taskDate = DateTime(
              task.dueDate.year,
              task.dueDate.month,
              task.dueDate.day,
            );
            return taskDate.isAfter(today) && taskDate.isBefore(weekEnd);
          }).toList();
          break;
      }
    }

    // Apply completion filter
    if (filterCompleted != null) {
      filtered = filtered.where((task) => task.isCompleted == filterCompleted).toList();
    }

    return filtered;
  }

  @override
  List<Object?> get props => [tasks, filterDateCategory, filterCompleted];
}

class TaskError extends TaskState {
  final String message;

  const TaskError(this.message);

  @override
  List<Object> get props => [message];
}

class TaskActionSuccess extends TaskState {
  final String message;

  const TaskActionSuccess(this.message);

  @override
  List<Object> get props => [message];
}