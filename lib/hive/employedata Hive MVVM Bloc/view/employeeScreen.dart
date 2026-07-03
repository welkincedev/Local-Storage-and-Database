import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/employeeBloc.dart';
import '../blocs/employeeEvent.dart';
import '../models/employe.dart';

class AddEditEmployeeScreen extends StatefulWidget {
  final Employee? employee; // null = Add, not null = Edit

  const AddEditEmployeeScreen({super.key, this.employee});

  @override
  State<AddEditEmployeeScreen> createState() => _AddEditEmployeeScreenState();
}

class _AddEditEmployeeScreenState extends State<AddEditEmployeeScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _name;
  late TextEditingController _email;
  late TextEditingController _phone;
  late TextEditingController _position;
  late TextEditingController _salary;

  String? _department;
  DateTime? _selectedDate;

  final List<String> _departments = [
    "IT",
    "HR",
    "Finance",
    "Sales",
    "Marketing",
    "Operations"
  ];

  @override
  void initState() {
    super.initState();

    final e = widget.employee;

    _name = TextEditingController(text: e?.name ?? '');
    _email = TextEditingController(text: e?.email ?? '');
    _phone = TextEditingController(text: e?.phoneNumber.toString() ?? '');
    _position = TextEditingController(text: e?.position ?? '');
    _salary = TextEditingController(text: e?.salary.toString() ?? '');

    _department = e?.department;
    _selectedDate = e?.joiningDate;
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _position.dispose();
    _salary.dispose();
    super.dispose();
  }

  void _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() => _selectedDate = pickedDate);
    }
  }

  void _saveEmployee() {
    if (!_formKey.currentState!.validate()) return;
    if (_department == null || _selectedDate == null) return;

    final bloc = context.read<EmployeeBloc>();

    final employee = Employee(
      id: widget.employee?.id ?? DateTime.now().millisecondsSinceEpoch,
      name: _name.text.trim(),
      email: _email.text.trim(),
      phoneNumber: int.parse(_phone.text.trim()),
      position: _position.text.trim(),
      department: _department!,
      salary: int.parse(_salary.text.trim()),
      joiningDate: _selectedDate!,
      isActive: widget.employee?.isActive ?? true,
    );

    if (widget.employee == null) {
      bloc.add(AddEmployeeEvent(employee));
    } else {
      bloc.add(UpdateEmployeeEvent(employee));
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.employee != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? "Edit Employee" : "Add Employee"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: "Name"),
                validator: (v) =>
                v == null || v.isEmpty ? "Enter name" : null,
              ),

              TextFormField(
                controller: _email,
                decoration: const InputDecoration(labelText: "Email"),
                validator: (v) =>
                v == null || !v.contains("@") ? "Enter valid email" : null,
              ),

              TextFormField(
                controller: _phone,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Phone"),
                validator: (v) =>
                v == null || v.length < 10 ? "Enter valid phone" : null,
              ),

              TextFormField(
                controller: _position,
                decoration: const InputDecoration(labelText: "Position"),
                validator: (v) =>
                v == null || v.isEmpty ? "Enter position" : null,
              ),

              DropdownButtonFormField<String>(
                value: _department,
                items: _departments
                    .map((d) => DropdownMenuItem(
                  value: d,
                  child: Text(d),
                ))
                    .toList(),
                onChanged: (v) => setState(() => _department = v),
                decoration: const InputDecoration(labelText: "Department"),
                validator: (v) => v == null ? "Select department" : null,
              ),

              TextFormField(
                controller: _salary,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Salary"),
                validator: (v) =>
                v == null || v.isEmpty ? "Enter salary" : null,
              ),

              const SizedBox(height: 12),

              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  _selectedDate == null
                      ? "Select Joining Date"
                      : _selectedDate.toString().split(" ")[0],
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: _pickDate,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _saveEmployee,
                child: Text(isEdit ? "Update" : "Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}