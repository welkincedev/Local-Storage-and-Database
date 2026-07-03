import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  String username;

  HomeScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(username),
      ),
    );
  }
}
