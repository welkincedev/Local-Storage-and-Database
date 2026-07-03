import 'package:loaclstorages_db/hive/employedata%20Hive%20MVVM%20Bloc/repositeries/employeeRepository.dart';

class EmployeeViewModel {
  final EmployeeRepository _repository;

  EmployeeViewModel({required EmployeeRepository repository})
      : _repository = repository;

  Map<String, String> validateEmployee({
    required String name,
    required String email,
    required String phoneNumber,
    required String position,
    required String department,
    required String salary,
  }) {
    final errors = <String, String>{};
    if (name.trim().isEmpty) {
      errors['name'] = 'name is required';
    } else if (name.length < 3) {
      errors['name'] = 'name mustbe atleast three chatreters';
    }

    if (email.trim().isEmpty) {
      errors['email'] = 'email is required';
    } else if (!_isValidEmail(email)) {
      errors['email'] = 'email mustbe atleast three chatreters';
    }

    if (phoneNumber.trim().isEmpty) {
      errors['phoneNumber'] = 'Phone Number is required';
    } else if (!_isValidPhoneNumber(phoneNumber)) {
      errors['phoneNumber'] = 'Phonumber must be 10 diigits';
    }

    if (position.trim().isEmpty) {
      errors['position'] = 'Position is required';
    }

    if (position.trim().isEmpty) {
      errors['position'] = 'Position is required';
    }

    if (department.trim().isEmpty) {
      errors['department'] = 'Department is required';
    }

    if (salary.trim().isEmpty) {
      errors['salary'] = 'salary is required';
    } else {
      try {
        final salaryValue = double.parse(salary);
        if (salaryValue <= 0) {
          errors['salary'] = 'Please enter a valid salary amount';
        }
      } catch (e) {
        errors['salary'] = 'Please enter a valid salary amount';
      }
    }
    return errors;
  }

  bool _isValidEmail(String email) {
    final emailRegEx =
        RegExp(r"[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");
    return emailRegEx.hasMatch(email);
  }

  bool _isValidPhoneNumber(String phoneNumber) {
    final phoneNumberRegEx = RegExp(r"^[789]\d{9}$");
    return phoneNumberRegEx.hasMatch(phoneNumber);
  }

  int calulateYearOfService(DateTime joiningaDate) {
    final today = DateTime.now();
    return today.year - joiningaDate.year;
  }

  String formatPhoneNumber(String phone) {
    final cleaned = phone.replaceAll(RegExp(r'[^\d]'), '');
    if (cleaned.length == 10) {
      return '${cleaned.substring(0, 3)}-${cleaned.substring(3, 6)}-${cleaned.substring(6, 10)}';
    }
    return phone;
  }

  String getInitials(String name) {
    final parts = name.split('');
    if (parts.length >= 10) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, 1).toUpperCase();
  }

  // Future<double> calculateTotalPayroll() async {
  //   final employee = await _repository.getAllEmployees();
  //   return employee.fold<double>(0.0,(sum, emp) => sum + emp.salary);
  // }

  Future<List<String>> getAllDepartments() async {
    final employee = await _repository.getAllEmployees();
    final departments = <String>{};
    for (var emp in employee) {
      departments.add(emp.department);
    }
    return departments.toList()..sort();
  }
}
