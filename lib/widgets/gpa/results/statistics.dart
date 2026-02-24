import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/providers/acumaltive_gpa_provider.dart';
import 'package:gpa_calculator/providers/gpa_provider.dart';
import 'package:gpa_calculator/providers/subjects_provider.dart';
import 'package:gpa_calculator/providers/total_hours_provider.dart';
import 'package:gpa_calculator/widgets/gpa/results/chart/chart.dart';
import 'package:gpa_calculator/widgets/gpa/results/gpa.dart';

class Statistics extends ConsumerWidget {
  const Statistics({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prevAcumaltiveGpa = ref.watch(acumaltiveGpaProvider);
    return TweenAnimationBuilder(
      duration: const Duration(seconds: 1),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Container(
            margin: const EdgeInsets.all(15),

            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    if (prevAcumaltiveGpa > 4 || prevAcumaltiveGpa < 0)
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.info),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Please enter valid GPA to get right values!',
                            ),
                          ),
                        ],
                      ),
                    const Text('Your GPA'),
                    const SizedBox(height: 20),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [Chart(), Gpa()],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Text('Semester Hours: ${ref.watch(hoursProvider)} '),
                        Text(
                          'Passed Hours: ${ref.watch(hoursProvider) + ref.watch(totalHoursProvider)} ',
                        ),
                        Text('Rank: ${ref.watch(gpaMarkProvider)} '),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
