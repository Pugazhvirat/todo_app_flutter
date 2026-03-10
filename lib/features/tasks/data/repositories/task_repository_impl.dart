import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_remote_datasource.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remote;

  TaskRepositoryImpl(this.remote);

  @override
  Future<List<TaskEntity>> getTasks() {
    return remote.getTasks();
  }

  @override
  Future<void> addTask(String title) {
    return remote.addTask(title);
  }

  @override
  Future<void> deleteTask(String id) {
    return remote.deleteTask(id);
  }

  @override
  Future<void> updateTask(String id, String title) {
    return remote.updateTask(id, title);
  }

  @override
  Future<void> toggleTask(String id, bool completed) {
    return remote.toggleTask(id, completed);
  }
}
