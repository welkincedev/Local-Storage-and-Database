import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final bool isDark;
  final Function(bool) onThemeChanged;

  const HomePage({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blueGrey,
        title: const Text("Theme Switcher"),
        actions: [
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () {
              onThemeChanged(!isDark);
            },
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isDark ? "Dark Theme" : "Light Theme",
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20)],
        ),
      ),
    );
  }
}