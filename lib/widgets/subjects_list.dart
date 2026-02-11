import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/models/subject.dart';
import 'package:gpa_calculator/providers/subjects_provider.dart';
import 'package:gpa_calculator/widgets/subject_container.dart';

class SubjectsList extends ConsumerStatefulWidget {
  const SubjectsList({super.key});
  @override
  ConsumerState<SubjectsList> createState() {
    return _SubjectsList();
  }
}

class _SubjectsList extends ConsumerState<SubjectsList> {
  @override
  Widget build(BuildContext context) {
    List<Subject> subjects = ref.read(subjectsProvider);
    return Container(
      margin: const EdgeInsets.only(right: 15, top: 15, left: 15, bottom: 30),
      decoration: const BoxDecoration(
        color: Color.fromARGB(84, 255, 255, 255),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            for (int i = 0; i < subjects.length; i++)
              TweenAnimationBuilder(
                tween: Tween<double>(begin: 0, end: 15),
                duration: const Duration(microseconds: 1000),
                builder: (context, value, child) {
                  return Padding(
                    padding: EdgeInsets.only(top: value, right: 15, left: 15),
                    child: SubjectContainer(
                      subject: subjects[i],
                      index: i,
                      onRemove: (index) {
                        setState(() {
                          ref
                              .read(subjectsProvider.notifier)
                              .removeSubject(index);
                        });
                      },
                    ),
                  );
                },
              ),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: () {
                  setState(() {
                    ref.read(subjectsProvider.notifier).addSubject(Subject());
                  });
                },
                icon: const Icon(Icons.add),
                label: Text('Add Subject ${subjects.length + 1}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
