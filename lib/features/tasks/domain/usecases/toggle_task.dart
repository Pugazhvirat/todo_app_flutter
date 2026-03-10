import '../repositories/task_repository.dart';

class ToggleTask {
  final TaskRepository repository;

  ToggleTask(this.repository);

  Future<void> call(String id, bool completed) async {
    return repository.toggleTask(id, completed);
  }
}
