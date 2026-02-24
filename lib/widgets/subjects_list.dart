import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/models/subject.dart';
import 'package:gpa_calculator/providers/subjects_provider.dart';
import 'package:gpa_calculator/widgets/subject_container.dart';

class SubjectsList extends ConsumerWidget {
  const SubjectsList({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Subject> subjects = ref.watch(subjectsProvider);
    return Container(
      margin: const EdgeInsets.only(right: 15, top: 15, left: 15, bottom: 10),
      decoration: const BoxDecoration(
        color: Color.fromARGB(51, 123, 123, 123),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            for (int i = 0; i < subjects.length; i++)
              TweenAnimationBuilder(
                tween: Tween<double>(begin: 0, end: 20),
                duration: const Duration(milliseconds: 900),
                curve: Curves.easeOutQuint,
                builder: (context, value, child) {
                  return Padding(
                    padding: EdgeInsets.only(top: value, right: 15, left: 15),
                    child: SubjectContainer(index: i),
                  );
                },
              ),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: () {
                  ref.read(subjectsProvider.notifier).addSubject(Subject());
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
