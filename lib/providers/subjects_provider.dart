import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:gpa_calculator/models/subject.dart';

class Notifier extends StateNotifier<List<Subject>> {
  Notifier() : super(const []);
  void addSubject(Subject subject) {
    state = [...state, subject];
  }

  void removeSubject(int index) {
    state = state.where((element) => state.indexOf(element) != index).toList();
  }

  void setSubjectHour(int index, int hour) {
    List<Subject> temp = state;
    temp[index].hours = hour;
    state = temp;
  }

  void setSubjectMark(int index, String mark) {
    List<Subject> temp = [...state];
    temp[index].mark = mark;
    state = temp;
  }

  void setRetakeStatus(int index, YesOrNo status) {
    List<Subject> temp = [...state];
    temp[index].isRetake = status;
    state = temp;
  }

  void setRetakedSubjectMark(int index, String mark) {
    List<Subject> temp = [...state];
    temp[index].retakedSubjectMark = mark;
    state = temp;
  }
}

final subjectsProvider = StateNotifierProvider<Notifier, List<Subject>>((ref) {
  return Notifier();
});
final hoursProvider = Provider((ref) {
  final subjects = ref.watch(subjectsProvider);
  int hours = 0;
  for (int i = 0; i < subjects.length; i++) {
    if (subjects[i].isRetake == YesOrNo.no) hours += subjects[i].hours;
  }
  return hours;
});
