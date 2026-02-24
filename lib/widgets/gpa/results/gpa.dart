import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/providers/gpa_provider.dart';
class Gpa extends ConsumerWidget {
  const Gpa({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: BoxBorder.all(
          color: ref.watch(gpaColorProvider),
          width: 10,
        ),
      ),
      alignment: AlignmentGeometry.center,
      child: TweenAnimationBuilder(
        tween: Tween<double>(
          begin: 0,
          end: ref.watch(gpaAfterCalculateProvider),
        ),
        duration: const Duration(milliseconds: 600),
        builder: (context, value, child) => Text(value.toStringAsPrecision(3)),
        curve: Curves.bounceInOut,
      ),
    );
  }
}
