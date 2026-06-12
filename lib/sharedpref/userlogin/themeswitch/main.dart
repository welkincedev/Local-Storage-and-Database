import 'package:flutter/material.dart';
import 'package:loaclstorages_db/sharedpref/userlogin/themeswitch/homescreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late SharedPreferences _prefs;
  bool isDark = false;

  @override
  void initState() {
    super.initState();
    loadTheme();
  }

  Future<void> loadTheme() async {
    _prefs = await SharedPreferences.getInstance();

    setState(() {
      isDark = _prefs.getBool('theme') ?? false;
    });
  }

  Future<void> changeTheme(bool value) async {
    await _prefs.setBool('theme', value);

    setState(() {
      isDark = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: HomePage(
        isDark: isDark,
        onThemeChanged: changeTheme,
      ),
    );
  }
}