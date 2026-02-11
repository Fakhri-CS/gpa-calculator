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
    return Container(
      margin: const EdgeInsets.only(right: 15, top: 15, left: 15, bottom: 15),
      decoration: const BoxDecoration(
        color: Color.fromARGB(84, 255, 255, 255),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child:  Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              children: [
                const Text('Acumaltive Average: '),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    textAlignVertical: TextAlignVertical.bottom,
                    decoration: InputDecoration(
                      prefix: const Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Icon(Icons.align_vertical_bottom, size: 15,),
                      ),
                      
                      border: const OutlineInputBorder(),
                      fillColor:Theme.of(context).colorScheme.surfaceContainer,
                      filled: true,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20,),
            Row(
              children: [
                const Text('Total of Hours: '),
                const SizedBox(width: 50),
                Expanded(
                  child: TextField(
                    textAlignVertical: TextAlignVertical.bottom,
                    decoration: InputDecoration(
                      
                      prefix: const Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Icon(Icons.hourglass_empty, size: 15,),
                      ),
                      border: const OutlineInputBorder(),
                      fillColor:      Theme.of(context).colorScheme.surfaceContainer,
                      filled: true,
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
