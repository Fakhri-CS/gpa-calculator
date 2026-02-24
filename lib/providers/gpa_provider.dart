import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gpa_calculator/models/subject.dart';
import 'package:gpa_calculator/providers/acumaltive_gpa_provider.dart';
import 'package:gpa_calculator/providers/subjects_provider.dart';
import 'package:gpa_calculator/providers/total_hours_provider.dart';

double semseterPoints(List<Subject> subjects) {
  double sum = 0;
  for (int i = 0; i < subjects.length; i++) {
    sum += subjects[i].hours * subjects[i].markInNumbers;
  }
  return sum;
}

double retakedPoints(List<Subject> subjects) {
  double retaked = 0;
  for (int i = 0; i < subjects.length; i++) {
    if (subjects[i].isRetake == YesOrNo.yes) {
      retaked += subjects[i].hours * subjects[i].retakedSubjectMarkInNumbers;
    }
  }
  return retaked;
}

double retakedHours(List<Subject> subjects) {
  double retakedHours = 0;
  for (int i = 0; i < subjects.length; i++) {
    if (subjects[i].isRetake == YesOrNo.yes) {
      retakedHours += subjects[i].hours;
    }
  }
  return retakedHours;
}

final gpaAfterCalculateProvider = Provider((ref) {
  final subjects = ref.watch(subjectsProvider);
  final semesterHours = ref.watch(hoursProvider);
  final acumaltiveGpa = ref.watch(acumaltiveGpaProvider);
  final passedHours = ref.watch(totalHoursProvider);

  if (subjects.isEmpty) {
    return 0.0;
  }
  if (acumaltiveGpa > 4 || acumaltiveGpa < 0) {
    return 0.0;
  }
  double semesterPoints = semseterPoints(subjects),
      retakedSubjectsPoints = retakedPoints(subjects),
      retakedHoursSum = retakedHours(subjects);
  if (passedHours < retakedHoursSum) {
    return 0.0;
  }
  double totalPoints =
      semesterPoints + (acumaltiveGpa * passedHours) - retakedSubjectsPoints;
  int totalHours = passedHours + semesterHours;
  if (totalHours == 0 || totalPoints == 0) {
    return 0.0;
  }
  String result = (totalPoints / totalHours).toStringAsFixed(3);
  return double.parse(result);
});

final gpaColorProvider = Provider((ref) {
  final gpa = ref.watch(gpaAfterCalculateProvider);
  if (gpa >= 3.645) {
    return Colors.green;
  } else if (gpa >= 2.995) {
    return Colors.amber;
  } else if (gpa >= 2.495) {
    return Colors.orange;
  } else if (gpa >= 1.995) {
    return Colors.redAccent;
  } else {
    return Colors.red;
  }
});

final gpaMarkProvider = Provider((ref) {
  final gpa = ref.watch(gpaAfterCalculateProvider);
  if (gpa >= 3.645) {
    return 'Excellent';
  } else if (gpa >= 2.995) {
    return 'Very Good';
  } else if (gpa >= 2.495) {
    return 'Good';
  } else if (gpa >= 1.995) {
    return 'Satisfactory';
  } else {
    return 'Weak';
  }
});

