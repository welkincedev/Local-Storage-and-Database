import 'package:hive/hive.dart';
part 'employe.g.dart';

@HiveType(typeId: 0)
class Employee {
  @HiveField(0)
  late int id;
  @HiveField(1)
  late String name;
  @HiveField(2)
  late String email;
  @HiveField(3)
  late int phoneNumber;
  @HiveField(4)
  late String position;
  @HiveField(5)
  late String department;
  @HiveField(6)
  late int salary;
  @HiveField(7)
  late DateTime joiningDate;
  @HiveField(8)
  late bool isActive;

  Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.position,
    required this.department,
    required this.salary,
    required this.joiningDate,
    this.isActive = true,
  });

  Employee copyWith({
    int? id,
    String? name,
    String? email,
    int? phoneNumber,
    String? position,
    String? department,
    int? salary,
    DateTime? joiningDate,
    bool? isActive,
  }) {
    return Employee(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      position: position ?? this.position,
      department: department ?? this.department,
      salary: salary ?? this.salary,
      joiningDate: joiningDate ?? this.joiningDate,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() {
    return 'Employee('
        'id: $id, '
        'name: $name, '
        'email: $email, '
        'phoneNumber: $phoneNumber, '
        'position: $position, '
        'department: $department, '
        'salary: $salary, '
        'joiningDate: $joiningDate, '
        'isActive: $isActive'
        ')';
  }
}
