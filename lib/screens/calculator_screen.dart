import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/providers/error_provider.dart';
import 'package:gpa_calculator/providers/subjects_provider.dart';
import 'package:gpa_calculator/widgets/acumaltive_info.dart';
import 'package:gpa_calculator/widgets/highest_gpa/caluclation_info.dart';
import 'package:gpa_calculator/widgets/gpa/results/statistics.dart';
import 'package:gpa_calculator/widgets/subjects_list.dart';

class CalculatorScreen extends ConsumerStatefulWidget {
  const CalculatorScreen({super.key});

  @override
  ConsumerState<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends ConsumerState<CalculatorScreen> {
  bool _isError = false;
  void _showResult() {
    if (ref.read(isErrorProvider)) {
      setState(() {
        _isError = true;
      });
    } else {
      setState(() {
        _isError = false;
      });
      showBottomSheet(
        context: context,
        builder: (ctx) {
          return const Statistics();
        },
      );
    }
  }

  void _showCalculationSheet() {
    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      builder: (ctx) {
        return const CaluclationInfo();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(subjectsProvider);
    List<Widget> widgetList = [
      const AcumaltiveInfo(),
      const SubjectsList(),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
        child: ElevatedButton(
          onPressed: _showResult,
          child: const Text('Calculate'),
        ),
      ),
      if (_isError) Text(errorMessage, textAlign: TextAlign.center),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
        child: TextButton.icon(
          icon: const Icon(Icons.calculate),
          onPressed: _showCalculationSheet,
          label: const Text('Calculate Highest GPA'),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    ];
    return ListView.builder(
      itemCount: widgetList.length,
      itemBuilder: (context, index) {
        return widgetList[index];
      },
    );
  }
}
