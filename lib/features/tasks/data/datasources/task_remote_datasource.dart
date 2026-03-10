import 'package:todo_app/features/tasks/data/models/task_model.dart';

abstract class TaskRemoteDataSource {
  Future<List<TaskModel>> getTasks();

  Future<void> addTask(String title);

  Future<void> deleteTask(String id);

  Future<void> updateTask(String id, String title);

  Future<void> toggleTask(String id, bool completed);
}
