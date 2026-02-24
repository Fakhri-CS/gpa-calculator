import 'package:uuid/uuid.dart';

const List<String> marks = [
  'a',
  'a-',
  'b+',
  'b',
  'b-',
  'c+',
  'c',
  'c-',
  'd+',
  'd',
  'd-',
  'f',
];
const List<String> retakeMarks = [
  'c+',
  'c',
  'c-',
  'd+',
  'd',
  'd-',
  'f',
];
const uuid = Uuid();
enum YesOrNo {yes, no}
class Subject {
  Subject({
    this.mark = 'a',
    this.hours = 3,
    this.isRetake = YesOrNo.no,
    this.retakedSubjectMark = 'c+',
  }) : id = uuid.v4();
  final String id;
  int hours;
  String mark;
  YesOrNo isRetake;
  String? retakedSubjectMark;
  double get retakedSubjectMarkInNumbers {
    switch (retakedSubjectMark) {
      case 'c+':
        return 2.5;
      case 'c':
        return 2;
      case 'c-':
        return 1.75;
      case 'd+':
        return 1.5;
      case 'd':
        return 1.25;
      case 'd-':
        return 1;
      case 'f':
        return 0.5;
      default:
        return 0;
    }
  }

  double get markInNumbers {
    switch (mark) {
      case 'a':
        return 4;
      case 'a-':
        return 3.75;
      case 'b+':
        return 3.5;
      case 'b':
        return 3;
      case 'b-':
        return 2.75;
      case 'c+':
        return 2.5;
      case 'c':
        return 2;
      case 'c-':
        return 1.75;
      case 'd+':
        return 1.5;
      case 'd':
        return 1.25;
      case 'd-':
        return 1;
      case 'f':
        return 0.5;
      default:
        return 0;
    }
  }
}
