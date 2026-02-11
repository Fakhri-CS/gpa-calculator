import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/providers/subjects_provider.dart';

class Chart extends ConsumerWidget {
  const Chart({super.key});
  Color setColor(double gpa) {
    if (3.65 <= gpa && gpa <= 4) {
      return Colors.green;
    } else if (3 <= gpa && gpa <= 3.64) {
      return Colors.amber;
    } else if (2.5 <= gpa && gpa <= 2.99) {
      return Colors.orange;
    } else if (2 <= gpa && gpa <= 2.49) {
      return Colors.redAccent;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: BoxBorder.all(
          color: setColor(ref.read(subjectsProvider.notifier).calculatedGpa),
          width: 10,
        ),
      ),
      alignment: AlignmentGeometry.center,
      child: TweenAnimationBuilder(
        tween: Tween<double>(
          begin: 0,
          end: ref.read(subjectsProvider.notifier).calculatedGpa,
        ),
        duration: const Duration(milliseconds: 600),
        builder: (context, value, child) => Text(value.toStringAsPrecision(3)),
        curve: Curves.bounceInOut,
      ),
    );
  }
}
