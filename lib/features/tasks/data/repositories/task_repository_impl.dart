import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_remote_data_source.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  TaskRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Stream<Either<Failure, List<TaskEntity>>> getTasks() {
    return remoteDataSource.getTasks()
        .map<Either<Failure, List<TaskEntity>>>((tasks) => Right(tasks))
        .handleError((error, stackTrace) {
      if (error is ServerException) {
        return Left<Failure, List<TaskEntity>>(ServerFailure(error.message));
      }
      return const Left<Failure, List<TaskEntity>>(ServerFailure('Failed to get tasks'));
    });
  }

  @override
  Future<Either<Failure, void>> createTask(TaskEntity task) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.createTask(task);
        return const Right(null);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } catch (e) {
        return const Left(ServerFailure('Failed to create task'));
      }
    } else {
      return const Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, void>> updateTask(TaskEntity task) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.updateTask(task);
        return const Right(null);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } catch (e) {
        return const Left(ServerFailure('Failed to update task'));
      }
    } else {
      return const Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTask(String taskId) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.deleteTask(taskId);
        return const Right(null);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } catch (e) {
        return const Left(ServerFailure('Failed to delete task'));
      }
    } else {
      return const Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, void>> toggleTaskStatus(String taskId, bool isCompleted) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.toggleTaskStatus(taskId, isCompleted);
        return const Right(null);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } catch (e) {
        return const Left(ServerFailure('Failed to toggle task status'));
      }
    } else {
      return const Left(NetworkFailure('No internet connection'));
    }
  }
}