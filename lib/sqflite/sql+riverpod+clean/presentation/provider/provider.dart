import 'package:loaclstorages_db/sqflite/sql+riverpod+clean/data/datasources/task_local_data_source.dart';
import 'package:loaclstorages_db/sqflite/sql+riverpod+clean/data/repositories/task_repository_implements.dart';
import 'package:loaclstorages_db/sqflite/sql+riverpod+clean/domain/entities/task.dart';
import 'package:loaclstorages_db/sqflite/sql+riverpod+clean/domain/repostries/task_repository.dart';
import 'package:loaclstorages_db/sqflite/sql+riverpod+clean/domain/usecases/task_usecases.dart';
import 'package:provider/provider.dart';


final taskLocalDataSourceProvider = Provider((ref) {
  return TaskLocalDataSource();
});

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final dataSource = ref.watch(taskLocalDataSourceProvider);
  return TaskRepositoryImplements(dataSource);
});

final getAllTaskUseCaseProvider = Provider((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return GetAllTaskUsecase(repository);
});

final addTaskUseCaseProvider = Provider((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return AddTaskUseCases(repository);
});

final updateTaskUseCaseProvider = Provider((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return UpdateTaskUseCases(repository);
});

final deleteTaskUseCaseProvider = Provider((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return DeleteTaskUseCases(repository);
});

final toggleTaskUseCaseProvider = Provider((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return ToggleTaskUseCase(repository);
});

final statusFilterProvider = StateProvider<String>((ref) => 'all');
final categoryFilterProvider = StateProvider<String>((ref) => 'All');
final searchQueryProvider = StateProvider<String>((ref) => '');

final taskProvider = FutureProvider<List<Task>>((ref) async {
  final useCase = ref.watch(getAllTaskUseCaseProvider);
  return await useCase.call();
});

final filterdTaskProvider = Provider<List<Task>>((ref) {
  final tasksAsyncValue = ref.watch(taskProvider);
  final statusFilter = ref.watch(statusFilterProvider);
  final categoryFilter = ref.watch(categoryFilterProvider);
  final searchQurey = ref.watch(searchQueryProvider);

  return tasksAsyncValue.when(
    data: (tasks) {
      List<Task> filterd = tasks;

      //filter by status
      if (statusFilter == 'pending') {
        filterd = filterd.where((tasks) => !tasks.isCompleted).toList();
      } else if (statusFilter == 'done') {
        filterd = filterd.where((tasks) => tasks.isCompleted).toList();
      }
      if (categoryFilter != 'All') {
        filterd = filterd
            .where((tasks) => tasks.category == categoryFilter)
            .toList();
      }

      //search
      if (searchQurey.isNotEmpty) {
        final query = searchQurey.toLowerCase();
        filterd = filterd
            .where(
              (tasks) =>
          tasks.title.toLowerCase().contains(query) ||
              tasks.description.toLowerCase().contains(query),
        )
            .toList();
      }

      // Sort by Due Date - Latest Task 1st
      filterd.sort((a, b) => a.dueDate.compareTo(b.dueDate));
      return filterd;
    },
    error: (_, _) => [],
    loading: () => [],
  );
});

//Statistics Providers (computed)
final totalTaskProvider = Provider<int>((ref) {
  final tasksAsync = ref.watch(taskProvider);
  return tasksAsync.when(
      data: (tasks) => tasks.length, error: (_, __) => 0, loading: () => 0);
});

final pendingTaskProvider = Provider<int>((ref) {
  final tasksAsync = ref.watch(taskProvider);
  return tasksAsync.when(
      data: (tasks) =>
      tasks
          .where((t) => !t.isCompleted)
          .length, error: (_, __) => 0, loading: () => 0);
});


final completedTaskProvider = Provider<int>((ref) {
  final tasksAsync = ref.watch(taskProvider);
  return tasksAsync.when(
      data: (tasks) =>
      tasks
          .where((t) => t.isCompleted)
          .length, error: (_, __) => 0, loading: () => 0);
});



final categoriesProvider = Provider<List<String>>((ref) {
  final tasksAsync = ref.watch(taskProvider);
  return tasksAsync.when(
    data: (tasks) {
      // filter or extract categories form tasks
      final categories =
      tasks.map((t) => t.category).toSet().toList();
      categories.insert(0, 'All');
      return categories;
    },
    loading: () => ['All'],
    error: (_, __) => ['All'],
  );
});

final addTaskProvider = FutureProvider.family<void, Task>((ref, task) async {
  final useCase = ref.watch(addTaskUseCaseProvider);
  await useCase.call(task);
  ref.invalidate(taskProvider);
});

final updateTaskProvider = FutureProvider.family<void, Task>((ref, task) async {
  final useCase = ref.watch(updateTaskUseCaseProvider);
  await useCase.call(task);
  ref.invalidate(taskProvider);
});

final deleteTaskProvider = FutureProvider.family<void, String>((ref, id) async {
  final useCase = ref.watch(deleteTaskUseCaseProvider);
  await useCase.call(id);
  ref.invalidate(taskProvider);
});

final toggleTaskProvider = FutureProvider.family<void, Task>((ref, task) async {
  final useCase = ref.watch(toggleTaskUseCaseProvider);
  await useCase.call(task);
  ref.invalidate(taskProvider);
});