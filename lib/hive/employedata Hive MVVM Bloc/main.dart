import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:loaclstorages_db/hive/employedata%20Hive%20MVVM%20Bloc/blocs/employeeBloc.dart';
import 'package:loaclstorages_db/hive/employedata%20Hive%20MVVM%20Bloc/models/employe.dart';
import 'package:loaclstorages_db/hive/employedata%20Hive%20MVVM%20Bloc/repositeries/employeeRepository.dart';
import 'package:loaclstorages_db/hive/employedata%20Hive%20MVVM%20Bloc/view/employeeListScreen.dart';
import 'package:loaclstorages_db/hive/employedata%20Hive%20MVVM%20Bloc/viewmodel/employee_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(EmployeeAdapter());
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final employeeRepository = EmployeeRepository();

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<EmployeeRepository>(
          create: (_) => employeeRepository,
        ),
      ],
      child: BlocProvider<EmployeeBloc>(
        create: (context) => EmployeeBloc(
          repository: context.read<EmployeeRepository>(),
          viewModel: EmployeeViewModel(
            repository: context.read<EmployeeRepository>(),
          ),
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Employee Management',
          home: const EmployeeListScreen(),
        ),
      ),
    );
  }
}