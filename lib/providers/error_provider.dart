import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/providers/acumaltive_gpa_provider.dart';
import 'package:gpa_calculator/providers/gpa_provider.dart';
import 'package:gpa_calculator/providers/subjects_provider.dart';
import 'package:gpa_calculator/providers/total_hours_provider.dart';

late String errorMessage;
final isErrorProvider = Provider((ref) {
  final subjects = ref.watch(subjectsProvider);
  final acumaltiveGpa = ref.watch(acumaltiveGpaProvider);
  final passedHours = ref.watch(totalHoursProvider);

  if (subjects.isEmpty) {
    errorMessage = 'Add at least 1 Subject!';
    return true;
  }
  if (acumaltiveGpa > 4 || acumaltiveGpa < 0) {
    errorMessage = 'Enter a valid GPA!';
    return true;
  }
  double retakedHoursSum = retakedHours(subjects);
  if (passedHours < retakedHoursSum) {
    errorMessage = 'Retaked hours must be greater than passed Hours!';
    return true;
  }
  if (passedHours == 0 && acumaltiveGpa > 0 ||
      passedHours > 0 && acumaltiveGpa == 0) {
    errorMessage = 'Please fill the cumulative info correctly!';
    return true;
  }
  return false;
});
