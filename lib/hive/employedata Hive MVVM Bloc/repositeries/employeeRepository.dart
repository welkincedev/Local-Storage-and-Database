import 'package:hive/hive.dart';
import 'package:loaclstorages_db/hive/employedata%20Hive%20MVVM%20Bloc/models/employe.dart';

class EmployeeRepository {
  static const String _employeeBoxName = 'employees';

  Future<Box<Employee>> _getBox() async {
    if (Hive.isBoxOpen(_employeeBoxName)) {
      return Hive.box(_employeeBoxName);
    }
    return await Hive.openBox<Employee>(_employeeBoxName);
  }

  Future<List<Employee>> getAllEmployees() async {
    try {
      final box = await _getBox();
      return box.values.toList();
    } catch (e) {
      throw Exception('Error fetching emplooyees : $e');
    }
  }

  Future<Employee?> getEmployeeById(String id) async {
    try {
      final box = await _getBox();
      for (var employee in box.values) {
        if (employee.id == id) {
          return employee;
        }
      }
      return null;
    } catch (e) {
      throw Exception('Error Fetching employee $e');
    }
  }

  Future<void> createEmployee(Employee employee) async {
    try {
      final box = await _getBox();
      await box.add(employee);
    } catch (e) {
      throw Exception('Error at Creating: $e');
    }
  }

  Future<void> updateEmployee(Employee employee) async {
    try {
      final box = await _getBox();
      int? keyToUpdate;
      for (var entry in box.toMap().entries) {
        if (entry.value.id == employee.id) {
          keyToUpdate = entry.key;
          break;
        }
      }
      if (keyToUpdate != null) {
        await box.putAt(keyToUpdate, employee);
      } else {
        throw Exception('Employee not found');
      }
    } catch (e) {
      throw Exception('Error in Updating Employee: $e');
    }
  }

  Future<void> deleteEmployee(int id) async {
    try {
      final box = await _getBox();
      dynamic keyToDelete;
      for (var entry in box.toMap().entries) {
        if (entry.value.id == id) {
          keyToDelete = entry.key;
          break;
        }
      }
      if (keyToDelete != null) {
        await box.delete(keyToDelete);
      } else {
        throw Exception('Employee not found');
      }
    } catch (e) {
      throw Exception('Error Deleting Employee: $e');
    }
  }

  Future<List<Employee>> searchEmployeeByName(String name) async {
    try {
      final box = await _getBox();
      final results = <Employee>[];
      for (var employee in box.values) {
        if (employee.name.toLowerCase().contains(name.toLowerCase())) {
          results.add(employee);
        }
      }
      return results;
    } catch (e) {
      throw Exception('Error Seraching Employees: $e');
    }
  }

  Future<List<Employee>> getEmployeeByDepartment(String department) async {
    try {
      final box = await _getBox();
      return box.values
          .where((employee) => employee.department == department)
          .toList();
    } catch (e) {
      throw Exception('Error fetching employees by department: $e');
    }
  }

  Future<int> getEmployeeCount() async {
    try {
      final box = await _getBox();
      return box.length;
    } catch (e) {
      throw Exception('Error Fetching Employees Count: $e');

    }
  }

  Future<void> clearAllEmployees() async {
    try {
      final box = await _getBox();
      await box.clear();
    } catch (e) {
      throw Exception('Error clearing Employees: $e');
    }
  }
}
