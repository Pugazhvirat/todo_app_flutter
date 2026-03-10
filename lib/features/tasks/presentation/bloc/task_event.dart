abstract class TaskEvent {}

class LoadTasks extends TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final String title;

  AddTaskEvent(this.title);
}

class UpdateTaskEvent extends TaskEvent {
  final String id;
  final String title;

  UpdateTaskEvent(this.id, this.title);
}

class ToggleTaskEvent extends TaskEvent {
  final String id;
  final bool completed;

  ToggleTaskEvent(this.id, this.completed);
}

class DeleteTaskEvent extends TaskEvent {
  final String id;

  DeleteTaskEvent(this.id);
}
