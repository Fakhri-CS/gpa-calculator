import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/providers/subjects_provider.dart';
import 'package:gpa_calculator/widgets/results/chart.dart';

class Statistics extends ConsumerStatefulWidget {
  const Statistics({super.key});
  @override
  ConsumerState<Statistics> createState() {
    return _Statistics();
  }
}

class _Statistics extends ConsumerState<Statistics> {
  @override
  Widget build(BuildContext context) {
    final String rank;
    final double gpa = ref.read(subjectsProvider.notifier).calculateGpa();
    final int hours = ref.read(subjectsProvider.notifier).sumHours();
    if (3.65 <= gpa && gpa <= 4) {
      rank = 'Excellent';
    } else if (3 <= gpa && gpa <= 3.64) {
      rank = 'Very Good';
    } else if (2.5 <= gpa && gpa <= 2.99) {
      rank = 'Good';
    } else if (2 <= gpa && gpa <= 2.49) {
      rank = 'Satisfactory';
    } else {
      rank = 'Weak';
    }
    return Container(
      margin: const EdgeInsets.only(right: 15, top: 15, left: 15, bottom: 15),
      decoration: const BoxDecoration(
        color: Color.fromARGB(84, 255, 255, 255),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Chart(),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [Text('Hours:$hours '), Text('Rank: $rank ')],
            ),
          ],
        ),
      ),
    );
  }
}
