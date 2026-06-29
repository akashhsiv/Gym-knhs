import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/date_keys.dart';
import '../../data/repositories/workout_repository.dart';
import '../../domain/models/workout_models.dart';
import '../../domain/services/cycle_progression.dart';
import '../notifications/workout_notification_service.dart';
import 'workout_dependencies.dart';

export '../../domain/models/workout_models.dart';

class WorkoutController extends Notifier<WorkoutState> {
  late WorkoutRepository _repository;
  late WorkoutNotificationService _notifications;
  bool _started = false;

  final _progression = const CycleProgression();

  @override
  WorkoutState build() {
    _repository = ref.watch(workoutRepositoryProvider);
    _notifications = ref.watch(workoutNotificationServiceProvider);

    if (!_started) {
      _started = true;
      scheduleMicrotask(load);
    }

    return const WorkoutState(isLoading: true);
  }

  WorkoutDay? get currentDay =>
      _progression.currentDay(state.days, state.currentCycleIndex);

  WorkoutDay? get nextDay =>
      _progression.nextDay(state.days, state.currentCycleIndex);

  bool get todayCompleted =>
      state.completedDateKey == localDateKey(DateTime.now());

  double get completionRate {
    if (state.history.isEmpty) {
      return 0;
    }
    final recent = state.history.take(14).length;
    return recent / 14;
  }

  int get currentStreak {
    if (state.history.isEmpty) {
      return 0;
    }
    final completed = state.history
        .map((entry) => localDateKey(entry.completedAt))
        .toSet();
    var streak = 0;
    var cursor = DateTime.now();
    while (completed.contains(localDateKey(cursor))) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    await _guard(() async {
      final snapshot = await _repository.loadSnapshot();
      state = _fromSnapshot(snapshot);
      await _notifications.reconcile(
        settings: snapshot.settings,
        todayCompleted: todayCompleted,
      );
    });
  }

  Future<void> addDay(String name) async {
    if (name.trim().isEmpty) {
      return;
    }
    await _guard(() async {
      state = _fromSnapshot(await _repository.addDay(name));
    });
  }

  Future<void> renameDay(String dayId, String name) async {
    if (name.trim().isEmpty) {
      return;
    }
    await _guard(() async {
      state = _fromSnapshot(await _repository.renameDay(dayId, name));
    });
  }

  Future<void> deleteDay(String dayId) async {
    await _guard(() async {
      state = _fromSnapshot(await _repository.deleteDay(dayId));
    });
  }

  Future<void> reorderDays(int oldIndex, int newIndex) async {
    await _guard(() async {
      state = _fromSnapshot(await _repository.reorderDays(oldIndex, newIndex));
    });
  }

  Future<void> addExercise({
    required String dayId,
    required String name,
    required int restSeconds,
    required List<int> reps,
  }) async {
    if (name.trim().isEmpty || reps.isEmpty) {
      return;
    }
    await _guard(() async {
      state = _fromSnapshot(
        await _repository.addExercise(
          dayId: dayId,
          name: name,
          restSeconds: restSeconds,
          reps: reps,
        ),
      );
    });
  }

  Future<void> deleteExercise(String dayId, String exerciseId) async {
    await _guard(() async {
      state = _fromSnapshot(
        await _repository.deleteExercise(dayId, exerciseId),
      );
    });
  }

  Future<void> reorderExercises(
    String dayId,
    int oldIndex,
    int newIndex,
  ) async {
    await _guard(() async {
      state = _fromSnapshot(
        await _repository.reorderExercises(dayId, oldIndex, newIndex),
      );
    });
  }

  Future<void> addSet({
    required String dayId,
    required String exerciseId,
    required int targetReps,
  }) async {
    if (targetReps <= 0) {
      return;
    }
    await _guard(() async {
      state = _fromSnapshot(
        await _repository.addSet(
          dayId: dayId,
          exerciseId: exerciseId,
          targetReps: targetReps,
        ),
      );
    });
  }

  Future<void> updateSet({
    required String dayId,
    required String exerciseId,
    required String setId,
    required int targetReps,
  }) async {
    if (targetReps <= 0) {
      return;
    }
    await _guard(() async {
      state = _fromSnapshot(
        await _repository.updateSet(
          dayId: dayId,
          exerciseId: exerciseId,
          setId: setId,
          targetReps: targetReps,
        ),
      );
    });
  }

  Future<void> deleteSet({
    required String dayId,
    required String exerciseId,
    required String setId,
  }) async {
    await _guard(() async {
      state = _fromSnapshot(
        await _repository.deleteSet(
          dayId: dayId,
          exerciseId: exerciseId,
          setId: setId,
        ),
      );
    });
  }

  Future<void> reorderSets({
    required String dayId,
    required String exerciseId,
    required int oldIndex,
    required int newIndex,
  }) async {
    await _guard(() async {
      state = _fromSnapshot(
        await _repository.reorderSets(
          dayId: dayId,
          exerciseId: exerciseId,
          oldIndex: oldIndex,
          newIndex: newIndex,
        ),
      );
    });
  }

  Future<void> updateSettings(UserSettings settings) async {
    await _guard(() async {
      final snapshot = await _repository.updateSettings(settings);
      state = _fromSnapshot(snapshot);
      await _notifications.reconcile(
        settings: settings,
        todayCompleted: todayCompleted,
      );
    });
  }

  Future<List<SetLog>> loadLastSetLogs(String exerciseId) {
    return _repository.loadLastSetLogs(exerciseId);
  }

  Future<void> updateExerciseMeta({
    required String dayId,
    required String exerciseId,
    String? youtubeUrl,
    String? notes,
  }) async {
    await _guard(() async {
      state = _fromSnapshot(
        await _repository.updateExerciseMeta(
          dayId: dayId,
          exerciseId: exerciseId,
          youtubeUrl: youtubeUrl,
          notes: notes,
        ),
      );
    });
  }

  Future<void> completeWorkout({
    required int durationMinutes,
    required bool moveToNextDay,
    required List<SetLog> setLogs,
    String? sessionNotes,
  }) async {
    await _guard(() async {
      final snapshot = await _repository.completeCurrentWorkout(
        durationMinutes: durationMinutes,
        moveToNextDay: moveToNextDay,
        setLogs: setLogs,
        sessionNotes: sessionNotes,
      );
      state = _fromSnapshot(snapshot);
      await _notifications.markWorkoutCompleted(snapshot.settings);
    });
  }

  Future<void> advanceAfterCompletion() async {
    await _guard(() async {
      state = _fromSnapshot(await _repository.advanceAfterCompletion());
    });
  }

  Future<void> resetProgress() async {
    await _guard(() async {
      state = _fromSnapshot(await _repository.resetProgress());
      await _notifications.reconcile(settings: state.settings);
    });
  }

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } catch (error) {
      state = state.copyWith(isLoading: false, errorMessage: error.toString());
    }
  }

  WorkoutState _fromSnapshot(WorkoutSnapshot snapshot) {
    return WorkoutState(
      isLoading: false,
      days: snapshot.days,
      history: snapshot.history,
      settings: snapshot.settings,
      currentCycleIndex: snapshot.currentCycleIndex,
      completedDateKey: snapshot.completedDateKey,
    );
  }
}
