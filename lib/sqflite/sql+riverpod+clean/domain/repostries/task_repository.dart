import 'package:loaclstorages_db/sqflite/sql+riverpod+clean/domain/entities/task.dart';

abstract class TaskRepository {


  // create
  Future<void> addTask(Task task);

  // Read
  Future<List<Task>> getAllTasks();

  Future<Task> getTaskById(String id);

  //Update
  Future<void> updateTask(Task task);

  //Delete
  Future<void> deleteTask(String id);

  // Continuously monitor all tasks
  Stream<List<Task>> watchAllTasks();
}
