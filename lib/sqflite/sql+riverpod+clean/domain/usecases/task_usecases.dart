import 'package:loaclstorages_db/sqflite/sql+riverpod+clean/domain/entities/task.dart';
import 'package:loaclstorages_db/sqflite/sql+riverpod+clean/domain/repostries/task_repository.dart';

class GetAllTaskUsecase{
  final TaskRepository repository;
  GetAllTaskUsecase(this.repository);
  Future<List<Task>> call() => repository.getAllTasks();
}

class AddTaskUseCases{
  final TaskRepository repository;
  AddTaskUseCases(this.repository);
  Future<void> call(Task task) => repository.addTask(task);
}

class UpdateTaskUseCases{
  final TaskRepository repository;
  UpdateTaskUseCases(this.repository);
  Future<void> call(Task task) => repository.updateTask(task);
}

class DeleteTaskUseCases{
  final TaskRepository repository;
  DeleteTaskUseCases(this.repository);
  Future<void> call(String id) => repository.deleteTask(id);
}

class ToggleTaskUseCase{
  final TaskRepository repository;
  ToggleTaskUseCase(this.repository);
  Future<void> call(Task task){
    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
    return repository.updateTask(updatedTask);
  }
}

class WatchAllTaskUseCase{
  final TaskRepository repository;
  WatchAllTaskUseCase(this.repository);
  Stream<List<Task>> call() => repository.watchAllTasks();
}