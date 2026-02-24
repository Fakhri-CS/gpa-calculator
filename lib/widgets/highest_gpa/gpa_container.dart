import 'package:flutter/material.dart';

class GpaContainer extends StatelessWidget {
  const GpaContainer({
    super.key,
    required this.gpa,
    required this.remindedHours,
  });
  final double gpa;
  final double remindedHours;
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 800),
      tween: Tween<double>(begin: 0, end: 200),
      builder: (context, value, child) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: value,
          margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color.fromARGB(70, 158, 158, 158),
                Color.fromARGB(73, 0, 0, 0)
              ],
              begin: .topLeft,
              end: .bottomRight,
            ),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black54),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [ 
              Text(
                'GPA: ${gpa.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.titleLarge
              ),
              const SizedBox(height: 20),
              Text(
                'If you got "A" Mark on $remindedHours reminded Hours!',
                textAlign: .center,
              ),
            ],
          ),
        );
      },
    );
  }
}
