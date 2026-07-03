import '../models/employe.dart';

abstract class EmployeeState {
  const EmployeeState();
}

class EmployeeInitial extends EmployeeState {
  EmployeeInitial();
}

class EmployeeLoading extends EmployeeState {
  EmployeeLoading();
}

class EmployeeLoaded extends EmployeeState {
  final List<Employee> employees;

  EmployeeLoaded(this.employees);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is EmployeeLoaded &&
              runtimeType == other.runtimeType &&
              employees == other.employees;

  @override
  int get hashCode => employees.hashCode;
}

class EmployeeCreated extends EmployeeState {
  final Employee employee;

  EmployeeCreated(this.employee);
}

class EmployeeUpdated extends EmployeeState {
  final Employee employee;

  EmployeeUpdated(this.employee);
}
class EmployeeDeleted extends EmployeeState {
  final String employeeId;

  EmployeeDeleted(this.employeeId);
}
class EmployeeSearchResults extends EmployeeState {
  final List<Employee> results;
  final String query;

  EmployeeSearchResults({required this.results, required this.query});
}

class EmployeeError extends EmployeeState {
  final String message;

  EmployeeError(this.message);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is EmployeeError &&
              runtimeType == other.runtimeType &&
              message == other.message;

  @override
  // TODO: implement hashCode
  int get hashCode => message.hashCode;
}

class SalaryStatisticsLoaded extends EmployeeState {
  final Map<String, double> statistics;

  SalaryStatisticsLoaded(this.statistics);
}

class DepartmentStatisticsLoaded extends EmployeeState {
  final Map<String, double> statistics;

  DepartmentStatisticsLoaded(this.statistics);
}

class EmployeeSorted extends EmployeeState {
  final List<Employee> employees;
  final String sortBy;
  final bool ascending;

  EmployeeSorted({
    required this.employees,
    required this.sortBy,
    required this.ascending
  });
}

class NoEmployeesFound extends EmployeeState {
  NoEmployeesFound();
}