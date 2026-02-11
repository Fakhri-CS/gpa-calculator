import 'package:flutter/material.dart';
import 'package:gpa_calculator/models/subject.dart';
import 'package:gpa_calculator/widgets/subject_container.dart';

class SubjectsList extends StatefulWidget {
  const SubjectsList({super.key});
  @override
  State<SubjectsList> createState() {
    return _SubjectsList();
  }
}

class _SubjectsList extends State<SubjectsList> {
  final List<Subject> _subjects = [];
  void _addSubject() {
    Subject subject = Subject();
    setState(() {
      _subjects.add(subject);
    });
  }

  void _removeSubject(int index) {
    _subjects.elementAt(index).dispose();
    setState(() {
      _subjects.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 15, top: 15, left: 15, bottom: 30),
      decoration: const BoxDecoration(
        color: Color.fromARGB(84, 255, 255, 255),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [

            for (int i = 0; i < _subjects.length; i++)
              Padding(
                padding: const EdgeInsets.only(top: 15, right: 15, left: 15),
                child: SubjectContainer(
                  subject: _subjects[i],
                  index: i,
                  onRemove: _removeSubject,
                ),
              ),

            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: _addSubject,
                icon: const Icon(Icons.add),
                label:  Text('Add Subject ${_subjects.length + 1}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
