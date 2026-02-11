import 'package:flutter/material.dart';
import 'package:gpa_calculator/widgets/Acumaltive_info.dart';
import 'package:gpa_calculator/widgets/results/statistics.dart';
import 'package:gpa_calculator/widgets/subjects_list.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  double _opacity = 0, _gpa = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      appBar: AppBar(
        title: const Text('GPA Calculator'),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.sunny))],
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AcumaltiveInfo(),
            const SubjectsList(),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _opacity = 1;
                  _gpa = 4;
                });
              },
              label: const Text('Calculate'),
              icon: const Icon(Icons.calculate),
            ),
            const AnimatedOpacity(
              opacity: 1,
              duration: Duration(seconds: 1),
              child: Statistics(),
            ),
          ],
        ),
      ),
    );
  }
}
