import 'package:bloc/bloc.dart';
import 'package:loaclstorages_db/hive/employedata%20Hive%20MVVM%20Bloc/models/employe.dart';

import '../repositeries/employeeRepository.dart';
import '../viewmodel/employee_viewmodel.dart';
import 'employeeEvent.dart';
import 'employeeState.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final EmployeeRepository _repository;
  final EmployeeViewModel _viewModel;
  List<Employee> _allEmployees = [];

  EmployeeBloc({
    required EmployeeRepository repository,
    required EmployeeViewModel viewModel
  })
      : _repository = repository,
        _viewModel = viewModel,
        super(EmployeeInitial()) {
    on<FetchEmployeeEvent>(_onFetchEmployees);
    on<AddEmployeeEvent>(_onAddEmployees);
    on<UpdateEmployeeEvent>(_onUpdateEmployees);
    on<DeleteEmployeeEvent>(_onDeleteEmployees);
    on<SearchEmployeeEvent>(_onSearchEmployees);
    on<ClearSearchEvent>(_onClearSearch);
    // on<FetchEmployeesByDepartmentEvent>(_onFetchEmployeesByDepartment);
    // on<SortEmployeesEvent>(_onSortEmployees);
  }

  Future<void> _onFetchEmployees(FetchEmployeeEvent event,
      Emitter<EmployeeState> emit) async {
    try {
      emit(EmployeeLoading());
      _allEmployees = await _repository.getAllEmployees();
      if (_allEmployees.isEmpty) {
        emit(NoEmployeesFound());
      } else {
        emit(EmployeeLoaded(_allEmployees));
      }
    } catch (e) {
      emit(EmployeeError('Failed to fetch employees: ${e.toString()}'));
    }
  }

  Future<void> _onAddEmployees(AddEmployeeEvent event,
      Emitter<EmployeeState> emit) async {
    try {
      emit(EmployeeLoading());
      await _repository.createEmployee(event.employee);
      _allEmployees.add(event.employee);
      emit(EmployeeCreated(event.employee));
      add(FetchEmployeeEvent());
    } catch (e) {
      emit(EmployeeError('Failed to Create employees: ${e.toString()}'));
    }
  }

 Future<void> _onUpdateEmployees(
     UpdateEmployeeEvent event,
     Emitter<EmployeeState> emit
     ) async{
    try{
      emit(EmployeeLoading());
      await _repository.updateEmployee(event.employee);
      final index = _allEmployees.indexWhere((e)=> e.id == event.employee.id);
      if(index != 1){
        _allEmployees[index] = event.employee;
      }
      emit(EmployeeUpdated(event.employee));
      add(FetchEmployeeEvent());
    }catch(e){
      emit(EmployeeError('Failed to Updtae ${e.toString()}'));
    }
 }

  Future<void> _onDeleteEmployees(
      DeleteEmployeeEvent event,
      Emitter<EmployeeState> emit
      ) async{
    try{
      emit(EmployeeLoading());
      await _repository.deleteEmployee(event.employeeId as int);
      _allEmployees.removeWhere((e)=> e.id == event.employeeId);
      emit(EmployeeLoaded(List.from(_allEmployees)));
      add(FetchEmployeeEvent());
    }catch(e){
      emit(EmployeeError('Failed to Delete ${e.toString()}'));
    }
  }

 Future<void> _onSearchEmployees(
     SearchEmployeeEvent event,
     Emitter<EmployeeState> emit
     ) async {
    try{
      emit(EmployeeLoading());
      final results = await _repository.searchEmployeeByName(event.query);
      emit(EmployeeSearchResults(results: results, query: event.query));
    }catch (e){
      emit(EmployeeError('Failed to Search Employee ${e.toString()}'));
    }
 }

  Future<void> _onClearSearch(
      ClearSearchEvent event,
      Emitter<EmployeeState> emit
      ) async {
    try{
      if(_allEmployees.isEmpty){
        emit(NoEmployeesFound());
      }else{
        emit(EmployeeLoaded(_allEmployees));
      }
    }catch (e){
      emit(EmployeeError('Failed to Clear Search Employee ${e.toString()}'));
    }
  }

}