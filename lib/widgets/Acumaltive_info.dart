import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/providers/acumaltive_gpa_provider.dart';
import 'package:gpa_calculator/providers/total_hours_provider.dart';

class AcumaltiveInfo extends ConsumerWidget {
  const AcumaltiveInfo({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalHour = ref.watch(totalHoursProvider);
    final cumulativeGpa = ref.watch(acumaltiveGpaProvider);
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Form(
        child: Column(
          children: [
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'If that\'s your first semester keep the fields empty.',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Icon(Icons.align_vertical_bottom, size: 50),
                const SizedBox(width: 12),
                SizedBox(
                  width: 200,
                  child: TextFormField(
                    initialValue: cumulativeGpa == 0
                        ? null
                        : cumulativeGpa.toString(),
                    onChanged: (value) {
                      final gpa = double.tryParse(value);
                      return ref
                          .read(acumaltiveGpaProvider.notifier)
                          .setAcumaltiveGpa(gpa ?? 0.0);
                    },
                    textAlignVertical: TextAlignVertical.bottom,
                    cursorHeight: 15,
                    decoration: const InputDecoration(
                      label: Text('cumulative Average: '),
                    ),
                    keyboardType: const TextInputType.numberWithOptions(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Icon(Icons.hourglass_empty_sharp, size: 50),
                const SizedBox(width: 12),

                SizedBox(
                  width: 200,
                  child: TextFormField(
                    initialValue: totalHour == 0 ? null : totalHour.toString(),
                    onChanged: (value) {
                      if (value.isEmpty) {
                        ref.read(totalHoursProvider.notifier).setTotalHours(0);
                        return;
                      }

                      final hours = int.tryParse(value) ?? 0;
                      ref
                          .read(totalHoursProvider.notifier)
                          .setTotalHours(hours);
                    },
                    cursorHeight: 15,
                    textAlignVertical: TextAlignVertical.bottom,
                    decoration: const InputDecoration(
                      label: Text('Total of Hours'),
                    ),
                    keyboardType: const TextInputType.numberWithOptions(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
