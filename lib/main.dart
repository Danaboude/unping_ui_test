import 'package:flutter/material.dart';
import 'package:unping_ui_test/theme.dart';
import 'views/registration_view.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Registration App',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const RegistrationView(),
    );
  }
}
