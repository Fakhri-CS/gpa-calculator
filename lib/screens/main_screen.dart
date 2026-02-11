import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/providers/subjects_provider.dart';
import 'package:gpa_calculator/widgets/Acumaltive_info.dart';
import 'package:gpa_calculator/widgets/results/statistics.dart';
import 'package:gpa_calculator/widgets/subjects_list.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  bool _showStatistics = false;
  double _opacity = 0;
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
                  _showStatistics = true;
                  _opacity = 1;
                });
              },
              label: const Text('Calculate'),
              icon: const Icon(Icons.calculate),
            ),
            AnimatedOpacity(
              opacity: _opacity,
              duration: const Duration(seconds: 1),
              child: _showStatistics ? Statistics() : null,
            ),
          ],
        ),
      ),
    );
  }
}
