import 'package:flutter/material.dart';
import 'package:gpa_calculator/widgets/gpa/results/chart/chart_bar.dart';

class Chart extends StatelessWidget {
  const Chart({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 150,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text('4'),
               Text('3'),
               Text('2'),
               Text('1'),
               Text('0'),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          height: 150,
          width: 150,
          decoration: BoxDecoration(
            border: BoxBorder.fromLTRB(
              left: const BorderSide(color: Colors.black, width: 2),
              bottom: const BorderSide(color: Colors.black, width: 2),
            ),
          ),
          alignment: Alignment.bottomCenter,
          child: const ChartBar(),
        ),
      ],
    );
  }
}
