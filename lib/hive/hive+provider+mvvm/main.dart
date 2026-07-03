import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:loaclstorages_db/hive/hive+provider+mvvm/view/loginscreen.dart';
import 'package:loaclstorages_db/hive/hive+provider+mvvm/view/registerscreen.dart';
import 'package:loaclstorages_db/hive/hive+provider+mvvm/viewmodel/auth_viewmodel.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  runApp(
    ChangeNotifierProvider(create: (_) => AuthViewModel(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'With Hive App',
      home: const LoginPage(),
    );
  }
}
