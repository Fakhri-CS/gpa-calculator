import 'package:flutter_riverpod/legacy.dart';

class TotalHoursNotifier extends StateNotifier<int> {
  TotalHoursNotifier() : super(0);
  void setTotalHours(int hours) {
    state = hours;
  }
}


final totalHoursProvider = StateNotifierProvider<TotalHoursNotifier, int>(
  (ref) => TotalHoursNotifier(),
);