import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/models/subject.dart';
import 'package:gpa_calculator/providers/subjects_provider.dart';

class SubjectContainer extends ConsumerStatefulWidget {
  const SubjectContainer({super.key, required this.index});
  final int index;
  @override
  ConsumerState<SubjectContainer> createState() {
    return _SubjectContainer();
  }
}

class _SubjectContainer extends ConsumerState<SubjectContainer> {
  YesOrNo _retake = YesOrNo.no;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final subjects = ref.watch(subjectsProvider);
    return Card(
      key: ValueKey(subjects[widget.index].id),
      elevation: 10,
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
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    ref
                        .read(subjectsProvider.notifier)
                        .removeSubject(widget.index);
                  },
                  icon: const Icon(Icons.remove_circle_outline),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: size.width > 420
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.spaceBetween,
              children: [
                DropdownMenu(
                  initialSelection: subjects[widget.index].mark,
                  width: 130,
                  menuHeight: 150,
                  label: const Text('Mark'),
                  dropdownMenuEntries: marks
                      .map((e) => DropdownMenuEntry(value: e, label: e))
                      .toList(),
                  onSelected: (value) {
                    ref
                        .read(subjectsProvider.notifier)
                        .setSubjectMark(widget.index, value ?? 'a');
                  },
                ),
                if (size.width > 420) const SizedBox(width: 12),
                DropdownMenu(
                  initialSelection: subjects[widget.index].hours,
                  label: const Text('Hours'),
                  width: 130,
                  menuHeight: 150,
                  dropdownMenuEntries: [1, 2, 3]
                      .map(
                        (e) => DropdownMenuEntry(value: e, label: e.toString()),
                      )
                      .toList(),
                  onSelected: (value) {
                    ref
                        .read(subjectsProvider.notifier)
                        .setSubjectHour(widget.index, value ?? 3);
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('Is the subject retaked?'),
            RadioGroup<YesOrNo>(
              groupValue: _retake,
              onChanged: (value) {
                if (value == null) {
                  return;
                }
                setState(() {
                  _retake = value;
                  ref
                      .read(subjectsProvider.notifier)
                      .setRetakeStatus(widget.index, _retake);
                });
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Expanded(
                    child: ListTile(
                      title: Text('No'),
                      leading: Radio<YesOrNo>(value: YesOrNo.no),
                    ),
                  ),
                  const Expanded(
                    child: ListTile(
                      title: Text('Yes'),
                      leading: Radio<YesOrNo>(value: YesOrNo.yes),
                    ),
                  ),
                  if (_retake == YesOrNo.yes && size.width > 420)
                    Expanded(
                      child: DropdownMenu(
                        initialSelection:
                            subjects[widget.index].retakedSubjectMark,
                        width: 130,
                        menuHeight: 150,
                        label: const Text('Previous Mark'),
                        dropdownMenuEntries: retakeMarks
                            .map((e) => DropdownMenuEntry(value: e, label: e))
                            .toList(),
                        onSelected: (value) {
                          ref
                              .read(subjectsProvider.notifier)
                              .setRetakedSubjectMark(widget.index, value ?? 'a');
                        },
                      ),
                    ),
                  if (_retake == YesOrNo.no && size.width > 420) const Spacer(),
                ],
              ),
            ),
            if (_retake == YesOrNo.yes && size.width <= 420)
              DropdownMenu(
                initialSelection: subjects[widget.index].retakedSubjectMark,
                width: 130,
                menuHeight: 150,
                label: const Text('Previous Mark'),
                dropdownMenuEntries: retakeMarks
                    .map((e) => DropdownMenuEntry(value: e, label: e))
                    .toList(),
                onSelected: (value) {
                  ref
                      .read(subjectsProvider.notifier)
                      .setRetakedSubjectMark(widget.index, value ?? 'a');
                },
              ),
          ],
        ),
      ),
    );
  }
}
