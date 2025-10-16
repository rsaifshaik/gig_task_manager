import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/create_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/toggle_task_status.dart';
import '../../domain/usecases/update_task.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetTasks getTasks;
  final CreateTask createTask;
  final UpdateTask updateTask;
  final DeleteTask deleteTask;
  final ToggleTaskStatus toggleTaskStatus;

  TaskBloc({
    required this.getTasks,
    required this.createTask,
    required this.updateTask,
    required this.deleteTask,
    required this.toggleTaskStatus,
  }) : super(TaskInitial()) {
    on<LoadTasksEvent>(_onLoadTasks);
    on<CreateTaskEvent>(_onCreateTask);
    on<UpdateTaskEvent>(_onUpdateTask);
    on<DeleteTaskEvent>(_onDeleteTask);
    on<ToggleTaskStatusEvent>(_onToggleTaskStatus);
    on<FilterTasksEvent>(_onFilterTasks);
  }

  Future<void> _onLoadTasks(LoadTasksEvent event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    await emit.forEach(
      getTasks(),
      onData: (result) {
        return result.fold(
              (failure) => TaskError(failure.message),
              (tasks) => TasksLoaded(tasks),
        );
      },
    );
  }

  Future<void> _onCreateTask(CreateTaskEvent event, Emitter<TaskState> emit) async {
    final result = await createTask(event.task);
    result.fold(
          (failure) => emit(TaskError(failure.message)),
          (_) {
        emit(const TaskActionSuccess('Task created successfully'));
        add(const LoadTasksEvent());
      },
    );
  }

  Future<void> _onUpdateTask(UpdateTaskEvent event, Emitter<TaskState> emit) async {
    final result = await updateTask(event.task);
    result.fold(
          (failure) => emit(TaskError(failure.message)),
          (_) {
        emit(const TaskActionSuccess('Task updated successfully'));
        add(const LoadTasksEvent());
      },
    );
  }

  Future<void> _onDeleteTask(DeleteTaskEvent event, Emitter<TaskState> emit) async {
    final result = await deleteTask(event.taskId);
    result.fold(
          (failure) => emit(TaskError(failure.message)),
          (_) {
        emit(const TaskActionSuccess('Task deleted successfully'));
        add(const LoadTasksEvent());
      },
    );
  }

  Future<void> _onToggleTaskStatus(
      ToggleTaskStatusEvent event,
      Emitter<TaskState> emit,
      ) async {
    final result = await toggleTaskStatus(event.taskId, event.isCompleted);
    result.fold(
          (failure) => emit(TaskError(failure.message)),
          (_) {
        emit(const TaskActionSuccess('Task status updated'));
        add(const LoadTasksEvent());
      },
    );
  }

  void _onFilterTasks(FilterTasksEvent event, Emitter<TaskState> emit) {
    if (state is TasksLoaded) {
      final currentState = state as TasksLoaded;
      emit(TasksLoaded(
        currentState.tasks,
        filterDateCategory: event.dateCategory,
        filterCompleted: event.isCompleted,
      ));
    }
  }
}