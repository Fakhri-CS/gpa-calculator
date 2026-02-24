import 'package:flutter_riverpod/legacy.dart';

class AcumaltiveGpaNotifier extends StateNotifier<double> {
  AcumaltiveGpaNotifier() : super(0);
  void setAcumaltiveGpa(double gpa) {
    state = gpa;
  }
}

final acumaltiveGpaProvider =
    StateNotifierProvider<AcumaltiveGpaNotifier, double>(
      (ref) => AcumaltiveGpaNotifier(),
    );