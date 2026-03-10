import '../../domain/entities/task_entity.dart';

class TaskModel extends TaskEntity {
  TaskModel({required super.id, required super.title, required super.completed});

  factory TaskModel.fromJson(String id, Map json) {
    return TaskModel(id: id, title: json["title"], completed: json["completed"]);
  }
}
