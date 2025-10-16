import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/task_repository.dart';

class ToggleTaskStatus {
  final TaskRepository repository;

  ToggleTaskStatus(this.repository);

  Future<Either<Failure, void>> call(String taskId, bool isCompleted) async {
    return await repository.toggleTaskStatus(taskId, isCompleted);
  }
}