import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/task_entity.dart';
import '../models/task_model.dart';

abstract class TaskRemoteDataSource {
  Stream<List<TaskModel>> getTasks();
  Future<void> createTask(TaskEntity task);
  Future<void> updateTask(TaskEntity task);
  Future<void> deleteTask(String taskId);
  Future<void> toggleTaskStatus(String taskId, bool isCompleted);
}

class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth firebaseAuth;

  TaskRemoteDataSourceImpl({
    required this.firestore,
    required this.firebaseAuth,
  });

  String get _userId {
    final user = firebaseAuth.currentUser;
    if (user == null) throw AuthException('User not authenticated');
    return user.uid;
  }

  CollectionReference get _tasksCollection {
    return firestore.collection('users').doc(_userId).collection('tasks');
  }

  @override
  Stream<List<TaskModel>> getTasks() {
    try {
      return _tasksCollection
          .orderBy('dueDate', descending: false)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => TaskModel.fromJson(doc.data() as Map<String, dynamic>, doc.id))
            .toList();
      });
    } catch (e) {
      throw ServerException('Failed to get tasks');
    }
  }

  @override
  Future<void> createTask(TaskEntity task) async {
    try {
      final taskModel = TaskModel.fromEntity(task);
      await _tasksCollection.add(taskModel.toJson());
    } catch (e) {
      throw ServerException('Failed to create task');
    }
  }

  @override
  Future<void> updateTask(TaskEntity task) async {
    try {
      final taskModel = TaskModel.fromEntity(task);
      await _tasksCollection.doc(task.id).update(taskModel.toJson());
    } catch (e) {
      throw ServerException('Failed to update task');
    }
  }

  @override
  Future<void> deleteTask(String taskId) async {
    try {
      await _tasksCollection.doc(taskId).delete();
    } catch (e) {
      throw ServerException('Failed to delete task');
    }
  }

  @override
  Future<void> toggleTaskStatus(String taskId, bool isCompleted) async {
    try {
      await _tasksCollection.doc(taskId).update({'isCompleted': isCompleted});
    } catch (e) {
      throw ServerException('Failed to toggle task status');
    }
  }
}