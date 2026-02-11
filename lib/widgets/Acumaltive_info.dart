import 'package:flutter/material.dart';

class AcumaltiveInfo extends StatefulWidget {
  const AcumaltiveInfo({super.key});
  @override
  State<AcumaltiveInfo> createState() {
    return _AcumaltiveInfo();
  }
}

class _AcumaltiveInfo extends State<AcumaltiveInfo> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: [
              Icon(
                Icons.align_vertical_bottom,
                size: 50,
                color: Theme.of(context).colorScheme.surfaceContainer,
              ),
              SizedBox(
                width: 200,
                height: 50,
                child: TextField(
                  textAlignVertical: TextAlignVertical.bottom,
                  decoration: InputDecoration(
                    label: const Text('Acumaltive Average: '),
                    fillColor: Theme.of(context).colorScheme.surfaceContainer,
                    filled: true,
                  ),
                  keyboardType: const TextInputType.numberWithOptions(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.hourglass_empty_sharp, size: 50, color: Theme.of(context).colorScheme.surfaceContainer,),
              SizedBox(
                width: 200,
                height: 50,
                child: TextField(
                  textAlignVertical: TextAlignVertical.bottom,
                  decoration: InputDecoration(
                    label: const Text('Total of Hours'),

                    fillColor: Theme.of(context).colorScheme.surfaceContainer,
                    filled: true,
                  ),

                  keyboardType: const TextInputType.numberWithOptions(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
