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
  double _opacity = 1;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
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
              key: ValueKey(widget.subject.id),
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DropdownMenu(
                  initialSelection: widget.subject.mark,

                  width: 130,
                  menuHeight: 150,
                  dropdownMenuEntries: marks
                      .map((e) => DropdownMenuEntry(value: e, label: e))
                      .toList(),
                  onSelected: (value) {
                    widget.subject.mark = value!;
                  },
                ),
                DropdownMenu(
                  initialSelection: widget.subject.hours,
                  width: 130,
                  menuHeight: 150,
                  dropdownMenuEntries: [1, 2, 3]
                      .map(
                        (e) => DropdownMenuEntry(value: e, label: e.toString()),
                      )
                      .toList(),
                  onSelected: (value) {
                    widget.subject.hours = value!;
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
