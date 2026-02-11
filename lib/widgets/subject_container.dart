import 'package:flutter/material.dart';
import 'package:gpa_calculator/models/subject.dart';

class SubjectContainer extends StatefulWidget {
  const SubjectContainer({
    super.key,
    required this.index,
    required this.subject,
    required this.onRemove,
  });
  final int index;
  final Subject subject;
  final void Function(int) onRemove;
  @override
  State<SubjectContainer> createState() => _SubjectContainerState();
}

class _SubjectContainerState extends State<SubjectContainer> {

  @override
  Widget build(BuildContext context) {
    return Card(
      key: ValueKey(widget.subject.id),
      // color: const Color.fromARGB(241, 255, 255, 255),
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Subject ${widget.index + 1}',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    widget.onRemove(widget.index);
                  },
                  icon: const Icon(Icons.remove_circle_outline),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DropdownMenu(
                  width: 130,
                  menuHeight: 150,
                  dropdownMenuEntries: marks
                      .map((e) => DropdownMenuEntry(value: e, label: e))
                      .toList(),
                  label: const Text('Mark'),
                  onSelected: (value) {
                    setState(() {
                      widget.subject.mark = value!;
                    });
                  },
                  controller: widget.subject.markController,
                ),
                DropdownMenu(
                  width: 130,
                  menuHeight: 150,
                  dropdownMenuEntries: [1, 2, 3]
                      .map(
                        (e) => DropdownMenuEntry(value: e, label: e.toString()),
                      )
                      .toList(),
                  label: const Text('Hours'),
                  onSelected: (value)  {
                      setState(() {
                        widget.subject.hours = value!;
                      });
                  },
                  controller: widget.subject.hoursController,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
