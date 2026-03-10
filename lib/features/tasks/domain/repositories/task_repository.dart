import '../entities/task_entity.dart';

abstract class TaskRepository {
  Future<List<TaskEntity>> getTasks();

  Future<void> addTask(String title);

  Future<void> updateTask(String id, String title);

  Future<void> deleteTask(String id);

  Future<void> toggleTask(String id, bool completed);
}
