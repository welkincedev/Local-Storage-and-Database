import 'package:loaclstorages_db/sqflite/sql+riverpod+clean/data/models/task_models.dart';
import 'package:loaclstorages_db/sqflite/sql+riverpod+clean/domain/entities/task.dart';
import '../../domain/repostries/task_repository.dart';
import '../datasources/task_local_data_source.dart';

class TaskRepositoryImplements extends TaskRepository {
  final TaskLocalDataSource localDataSource;

  TaskRepositoryImplements(this.localDataSource);

  @override
  Future<void> addTask(Task task) async {
    final taskModel = TaskModels.fromEntity(task);

    await localDataSource.insertTask(taskModel);
  }

  @override
  Future<void> deleteTask(String id) async {
    await localDataSource.deleteTask(id);
  }

  @override
  Future<List<Task>> getAllTasks() async {
    final tasks = await localDataSource.getAllTasks();

    return tasks;
  }

  @override
  Future<Task> getTaskById(String id) async {
    return await localDataSource.getTaskById(id);
  }

  @override
  Future<void> updateTask(Task task) async {
    final taskModel = TaskModels.fromEntity(task);

    await localDataSource.updateTask(taskModel);
  }

  @override
  Stream<List<Task>> watchAllTasks() async* {
    while (true) {
      final tasks = await getAllTasks();

      yield tasks;

      await Future.delayed(
        const Duration(milliseconds: 500),
      );
    }
  }
}

