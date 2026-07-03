import '../../domain/entities/task.dart';

class TaskModels extends Task {
  TaskModels({
    required super.id,
    required super.title,
    required super.description,
    required super.dueDate,
    required super.priority,
    required super.isCompleted,
    required super.category,
    required super.createdAt
  });

  factory TaskModels.fromJson(Map<String, dynamic> json){
    return TaskModels(id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        dueDate: DateTime.parse(json['dueDate'] as String),
        priority: json['priority'] as String,
        isCompleted: (json['isCompleted'] as int) == 1,
        category: json['category'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String)
    );
  }

  Map<String, dynamic> toJson(){
    return{
      'id' : id,
      'title' : title,
      'description':description,
      'dueDate':dueDate.toIso8601String(),
      'priority':priority,
      'isCompleted': isCompleted ? 1:0,
      'category':category,
      'createdAt':createdAt.toIso8601String()
    };
  }
  factory TaskModels.fromEntity(Task task){
    return TaskModels(id: task.id,
        title: task.title,
        description: task.description,
        dueDate: task.dueDate,
        priority: task.priority,
        isCompleted: task.isCompleted,
        category: task.category,
        createdAt: task.createdAt
    );
  }

}