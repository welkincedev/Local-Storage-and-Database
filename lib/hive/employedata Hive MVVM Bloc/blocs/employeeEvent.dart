import 'package:loaclstorages_db/hive/employedata%20Hive%20MVVM%20Bloc/models/employe.dart';

abstract class EmployeeEvent {
  EmployeeEvent();
}

class FetchEmployeeEvent extends EmployeeEvent {
  FetchEmployeeEvent();
}

class AddEmployeeEvent extends EmployeeEvent {
  final Employee employee;
  AddEmployeeEvent(this.employee);
}

class UpdateEmployeeEvent extends EmployeeEvent {
  final Employee employee;
  UpdateEmployeeEvent(this.employee);
}

class DeleteEmployeeEvent extends EmployeeEvent {
  final String employeeId;
  DeleteEmployeeEvent(this.employeeId);
}

class SearchEmployeeEvent extends EmployeeEvent {
  final String query;
  SearchEmployeeEvent(this.query);
}

class FilterByDepartmentEvent extends EmployeeEvent {
  final String department;
  FilterByDepartmentEvent(this.department);
}

class ClearSearchEvent extends EmployeeEvent {
  ClearSearchEvent();
}

class FetchEmployeesByDepartmentEvent extends EmployeeEvent {
  final String department;
  FetchEmployeesByDepartmentEvent(this.department);
}

class SortEmployeesEvent extends EmployeeEvent {
  final String sortBy;
  final bool ascending;
  SortEmployeesEvent({required this.ascending, required this.sortBy});
}

class FetchSalaryStatisticEvent extends EmployeeEvent {
  FetchSalaryStatisticEvent();
}

class FetchDepartmentStatisticEvent extends EmployeeEvent {
  FetchDepartmentStatisticEvent();
}