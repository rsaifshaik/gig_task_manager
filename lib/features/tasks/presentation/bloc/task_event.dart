import 'package:equatable/equatable.dart';
import '../../domain/entities/task_entity.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object?> get props => [];
}

class LoadTasksEvent extends TaskEvent {
  const LoadTasksEvent();
}

class CreateTaskEvent extends TaskEvent {
  final TaskEntity task;

  const CreateTaskEvent(this.task);

  @override
  List<Object> get props => [task];
}

class UpdateTaskEvent extends TaskEvent {
  final TaskEntity task;

  const UpdateTaskEvent(this.task);

  @override
  List<Object> get props => [task];
}

class DeleteTaskEvent extends TaskEvent {
  final String taskId;

  const DeleteTaskEvent(this.taskId);

  @override
  List<Object> get props => [taskId];
}

class ToggleTaskStatusEvent extends TaskEvent {
  final String taskId;
  final bool isCompleted;

  const ToggleTaskStatusEvent(this.taskId, this.isCompleted);

  @override
  List<Object> get props => [taskId, isCompleted];
}

class FilterTasksEvent extends TaskEvent {
  final String? dateCategory;
  final bool? isCompleted;

  const FilterTasksEvent({this.dateCategory, this.isCompleted});

  @override
  List<Object?> get props => [dateCategory, isCompleted];
}