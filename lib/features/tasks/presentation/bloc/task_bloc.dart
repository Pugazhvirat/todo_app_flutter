import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/task_repository.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository repository;

  TaskBloc(this.repository) : super(TaskInitial()) {
    on<LoadTasks>((event, emit) async {
      final tasks = await repository.getTasks();

      emit(TaskLoaded(tasks));
    });

    on<AddTaskEvent>((event, emit) async {
      await repository.addTask(event.title);

      final tasks = await repository.getTasks();

      emit(TaskLoaded(tasks));
    });

    on<DeleteTaskEvent>((event, emit) async {
      await repository.deleteTask(event.id);

      final tasks = await repository.getTasks();

      emit(TaskLoaded(tasks));
    });

    on<UpdateTaskEvent>((event, emit) async {
      await repository.updateTask(event.id, event.title);

      final tasks = await repository.getTasks();

      emit(TaskLoaded(tasks));
    });

    on<ToggleTaskEvent>((event, emit) async {
      await repository.toggleTask(event.id, event.completed);

      final tasks = await repository.getTasks();

      emit(TaskLoaded(tasks));
    });
  }
}
