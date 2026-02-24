import 'package:flutter/material.dart';
import 'package:gpa_calculator/screens/calculator_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({
    super.key,
    required this.onChangeTheme,
    required this.darkMode,
  });
  final void Function() onChangeTheme;
  final bool darkMode;
  @override
  State<MainScreen> createState() {
    return _MainScreen();
  }
}

class _MainScreen extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GPA Calculator'),
        actions: [
          IconButton(
            onPressed: widget.onChangeTheme,
            icon: widget.darkMode
                ? const Icon(Icons.nights_stay_rounded)
                : const Icon(Icons.sunny),
          ),
        ],
      ),
      body: const CalculatorScreen(),
    );
  }
}
