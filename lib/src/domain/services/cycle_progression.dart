import '../models/workout_models.dart';

class CycleProgression {
  const CycleProgression();

  WorkoutDay? currentDay(List<WorkoutDay> days, int currentCycleIndex) {
    if (days.isEmpty) {
      return null;
    }
    return days[_normalize(currentCycleIndex, days.length)];
  }

  WorkoutDay? nextDay(List<WorkoutDay> days, int currentCycleIndex) {
    if (days.isEmpty) {
      return null;
    }
    return days[_normalize(currentCycleIndex + 1, days.length)];
  }

  int advanceAfterCompletion(List<WorkoutDay> days, int currentCycleIndex) {
    if (days.isEmpty) {
      return 0;
    }
    return _normalize(currentCycleIndex + 1, days.length);
  }

  int keepCurrentDay(List<WorkoutDay> days, int currentCycleIndex) {
    if (days.isEmpty) {
      return 0;
    }
    return _normalize(currentCycleIndex, days.length);
  }

  int _normalize(int index, int length) {
    final value = index % length;
    return value < 0 ? value + length : value;
  }
}
