import '../repositories/task_repository.dart';

class UpdateTask {
  final TaskRepository repository;

  UpdateTask(this.repository);

  Future<void> call(String id, String title) async {
    return repository.updateTask(id, title);
  }
}
