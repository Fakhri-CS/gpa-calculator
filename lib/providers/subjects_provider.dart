import 'package:flutter_riverpod/legacy.dart';
import 'package:gpa_calculator/models/subject.dart';

class Notifier extends StateNotifier<List<Subject>> {
  Notifier() : super([]);
  void addSubject(Subject subject) {
    state = [...state, subject];
  }

  void removeSubject(int index) {
    state[index].dispose();
    state = state.where((element) => state.indexOf(element) != index).toList();
  }
  int sumHours() {
    int sumHours = 0;
    for(int i = 0; i < state.length; i++) {
      sumHours += state[i].hours;
    }
    return sumHours;
  }
  double calculateGpa() {
    double sum = 0;
    for(int i = 0; i < state.length; i++) {
      sum += state[i].hours * state[i].markInNumbers;
    }
    double result = sum / sumHours();
    return result;
  }
}

final subjectsProvider = StateNotifierProvider<Notifier, List<Subject>>((ref) {
  return Notifier();
});
