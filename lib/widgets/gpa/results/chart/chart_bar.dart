import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/providers/gpa_provider.dart';
class ChartBar extends ConsumerWidget {
  const ChartBar({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnimatedFractionallySizedBox(
      duration: const Duration(milliseconds: 600),
      heightFactor:
          ref.watch(gpaAfterCalculateProvider) * 25 / 100,
      widthFactor: 0.5,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        decoration: BoxDecoration(
          color: ref.watch(gpaColorProvider),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
        ),
      ),
    );
  }
}
