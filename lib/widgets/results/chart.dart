import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/providers/subjects_provider.dart';

class Chart extends ConsumerWidget {
  const Chart({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double gpa = ref.watch(subjectsProvider.notifier).calculateGpa();
    Color gpaColor;
    if(gpa <= 2) {
      gpaColor = Colors.red;
    }
    else {
      gpaColor = Colors.green;
    }
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: BoxBorder.all(color: gpaColor, width: 10),
      ),
      alignment: AlignmentGeometry.center,
      child: TweenAnimationBuilder(
        tween: Tween<double>(begin: 0, end: gpa),
        duration: const Duration(milliseconds: 600),
        builder: (context, value, child) => Text(value.toStringAsPrecision(3)),
        curve: Curves.bounceInOut,
      ),
    );
  }
}
