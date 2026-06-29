import 'package:collection/collection.dart';
import 'package:uuid/uuid.dart';

import '../../core/date_keys.dart';
import '../../domain/models/workout_models.dart';
import '../../domain/services/cycle_progression.dart';
import '../local/workout_local_data_source.dart';
import '../remote/supabase_sync_service.dart';

class WorkoutRepository {
  WorkoutRepository(this._local, this._sync);

  final WorkoutLocalDataSource _local;
  final SupabaseSyncService _sync;
  final _uuid = const Uuid();
  final _progression = const CycleProgression();

  Future<void> ensureSeeded() async {
    if (await _local.hasWorkoutDays()) {
      return;
    }

    await _local.saveCycle(_seedCycle());
    await _local.saveSettings(const UserSettings());
    await _local.saveCycleIndex(0);
  }

  Future<WorkoutSnapshot> loadSnapshot() async {
    return _local.loadSnapshot();
  }

  Future<WorkoutSnapshot> addDay(String name) async {
    final snapshot = await _local.loadSnapshot();
    final day = WorkoutDay(
      id: _uuid.v4(),
      name: name.trim(),
      sortOrder: snapshot.days.length,
      exercises: const [],
    );
    final days = [...snapshot.days, day];
    return _saveCycle(snapshot, days);
  }

  Future<WorkoutSnapshot> renameDay(String dayId, String name) async {
    final snapshot = await _local.loadSnapshot();
    final days = [
      for (final day in snapshot.days)
        if (day.id == dayId) day.copyWith(name: name.trim()) else day,
    ];
    return _saveCycle(snapshot, days);
  }

  Future<WorkoutSnapshot> deleteDay(String dayId) async {
    final snapshot = await _local.loadSnapshot();
    final days = snapshot.days.whereNot((day) => day.id == dayId).toList();
    final nextIndex = _progression.keepCurrentDay(
      days,
      snapshot.currentCycleIndex,
    );
    await _local.saveCycle(days);
    await _local.saveCycleIndex(nextIndex);
    final updated = (await _local.loadSnapshot()).copyWith(
      currentCycleIndex: nextIndex,
    );
    await _sync.pushSnapshot(updated);
    return updated;
  }

  Future<WorkoutSnapshot> reorderDays(int oldIndex, int newIndex) async {
    final snapshot = await _local.loadSnapshot();
    final days = _move(snapshot.days, oldIndex, newIndex);
    return _saveCycle(snapshot, days);
  }

  Future<List<SetLog>> loadLastSetLogs(String exerciseId) {
    return _local.loadLastSetLogs(exerciseId);
  }

  Future<WorkoutSnapshot> updateExerciseMeta({
    required String dayId,
    required String exerciseId,
    String? youtubeUrl,
    String? notes,
  }) async {
    final snapshot = await _local.loadSnapshot();
    final days = [
      for (final day in snapshot.days)
        if (day.id == dayId)
          day.copyWith(
            exercises: [
              for (final exercise in day.exercises)
                if (exercise.id == exerciseId)
                  exercise.copyWith(
                    youtubeUrl: youtubeUrl,
                    notes: notes,
                  )
                else
                  exercise,
            ],
          )
        else
          day,
    ];
    return _saveCycle(snapshot, days);
  }

  Future<WorkoutSnapshot> addExercise({
    required String dayId,
    required String name,
    required int restSeconds,
    required List<int> reps,
  }) async {
    final snapshot = await _local.loadSnapshot();
    final days = [
      for (final day in snapshot.days)
        if (day.id == dayId)
          day.copyWith(
            exercises: [
              ...day.exercises,
              _exercise(
                dayId: dayId,
                name: name.trim(),
                sortOrder: day.exercises.length,
                restSeconds: restSeconds,
                reps: reps,
              ),
            ],
          )
        else
          day,
    ];
    return _saveCycle(snapshot, days);
  }

  Future<WorkoutSnapshot> deleteExercise(
    String dayId,
    String exerciseId,
  ) async {
    final snapshot = await _local.loadSnapshot();
    final days = [
      for (final day in snapshot.days)
        if (day.id == dayId)
          day.copyWith(
            exercises: day.exercises
                .whereNot((exercise) => exercise.id == exerciseId)
                .toList(),
          )
        else
          day,
    ];
    return _saveCycle(snapshot, days);
  }

  Future<WorkoutSnapshot> addSet({
    required String dayId,
    required String exerciseId,
    required int targetReps,
  }) async {
    final snapshot = await _local.loadSnapshot();
    final days = [
      for (final day in snapshot.days)
        if (day.id == dayId)
          day.copyWith(
            exercises: [
              for (final exercise in day.exercises)
                if (exercise.id == exerciseId)
                  exercise.copyWith(
                    sets: [
                      ...exercise.sets,
                      WorkoutSet(
                        id: _uuid.v4(),
                        exerciseId: exercise.id,
                        sortOrder: exercise.sets.length,
                        targetReps: targetReps,
                      ),
                    ],
                  )
                else
                  exercise,
            ],
          )
        else
          day,
    ];
    return _saveCycle(snapshot, days);
  }

  Future<WorkoutSnapshot> updateSet({
    required String dayId,
    required String exerciseId,
    required String setId,
    required int targetReps,
  }) async {
    final snapshot = await _local.loadSnapshot();
    final days = [
      for (final day in snapshot.days)
        if (day.id == dayId)
          day.copyWith(
            exercises: [
              for (final exercise in day.exercises)
                if (exercise.id == exerciseId)
                  exercise.copyWith(
                    sets: [
                      for (final set in exercise.sets)
                        if (set.id == setId)
                          set.copyWith(targetReps: targetReps)
                        else
                          set,
                    ],
                  )
                else
                  exercise,
            ],
          )
        else
          day,
    ];
    return _saveCycle(snapshot, days);
  }

  Future<WorkoutSnapshot> deleteSet({
    required String dayId,
    required String exerciseId,
    required String setId,
  }) async {
    final snapshot = await _local.loadSnapshot();
    final days = [
      for (final day in snapshot.days)
        if (day.id == dayId)
          day.copyWith(
            exercises: [
              for (final exercise in day.exercises)
                if (exercise.id == exerciseId)
                  exercise.copyWith(
                    sets: exercise.sets
                        .whereNot((set) => set.id == setId)
                        .toList(),
                  )
                else
                  exercise,
            ],
          )
        else
          day,
    ];
    return _saveCycle(snapshot, days);
  }

  Future<WorkoutSnapshot> reorderSets({
    required String dayId,
    required String exerciseId,
    required int oldIndex,
    required int newIndex,
  }) async {
    final snapshot = await _local.loadSnapshot();
    final days = [
      for (final day in snapshot.days)
        if (day.id == dayId)
          day.copyWith(
            exercises: [
              for (final exercise in day.exercises)
                if (exercise.id == exerciseId)
                  exercise.copyWith(
                    sets: _move(exercise.sets, oldIndex, newIndex),
                  )
                else
                  exercise,
            ],
          )
        else
          day,
    ];
    return _saveCycle(snapshot, days);
  }

  Future<WorkoutSnapshot> reorderExercises(
    String dayId,
    int oldIndex,
    int newIndex,
  ) async {
    final snapshot = await _local.loadSnapshot();
    final days = [
      for (final day in snapshot.days)
        if (day.id == dayId)
          day.copyWith(exercises: _move(day.exercises, oldIndex, newIndex))
        else
          day,
    ];
    return _saveCycle(snapshot, days);
  }

  Future<WorkoutSnapshot> updateSettings(UserSettings settings) async {
    await _local.saveSettings(settings);
    final snapshot = await _local.loadSnapshot();
    await _sync.pushSnapshot(snapshot);
    return snapshot;
  }

  Future<WorkoutSnapshot> completeCurrentWorkout({
    required int durationMinutes,
    required bool moveToNextDay,
    required List<SetLog> setLogs,
    String? sessionNotes,
  }) async {
    final snapshot = await _local.loadSnapshot();
    final day = _progression.currentDay(
      snapshot.days,
      snapshot.currentCycleIndex,
    );
    if (day == null) {
      return snapshot;
    }

    final totalSets = setLogs.length;
    final totalReps = setLogs.fold<int>(0, (sum, log) => sum + log.reps);
    final historyId = _uuid.v4();
    final entry = WorkoutHistoryEntry(
      id: historyId,
      workoutDayId: day.id,
      workoutDayName: day.name,
      completedAt: DateTime.now(),
      totalSets: totalSets,
      totalReps: totalReps,
      durationMinutes: durationMinutes,
      notes: sessionNotes,
    );

    final logsWithHistoryId = [
      for (final log in setLogs) log.copyWith(historyEntryId: historyId),
    ];

    final nextIndex = moveToNextDay
        ? _progression.advanceAfterCompletion(
            snapshot.days,
            snapshot.currentCycleIndex,
          )
        : _progression.keepCurrentDay(
            snapshot.days,
            snapshot.currentCycleIndex,
          );
    final todayKey = localDateKey(entry.completedAt);

    await _local.saveHistoryEntry(entry, logsWithHistoryId);
    await _local.saveCycleIndex(nextIndex);
    await _local.saveCompletedDateKey(todayKey);

    final updated = await _local.loadSnapshot();
    await _sync.pushSnapshot(updated);
    return updated;
  }

  Future<WorkoutSnapshot> advanceAfterCompletion() async {
    final snapshot = await _local.loadSnapshot();
    final nextIndex = _progression.advanceAfterCompletion(
      snapshot.days,
      snapshot.currentCycleIndex,
    );
    await _local.saveCycleIndex(nextIndex);
    final updated = await _local.loadSnapshot();
    await _sync.pushSnapshot(updated);
    return updated;
  }

  Future<WorkoutSnapshot> resetProgress() async {
    await _local.resetProgress();
    final snapshot = await _local.loadSnapshot();
    await _sync.pushSnapshot(snapshot);
    return snapshot;
  }

  Future<WorkoutSnapshot> _saveCycle(
    WorkoutSnapshot snapshot,
    List<WorkoutDay> days,
  ) async {
    final normalized = [
      for (var dayIndex = 0; dayIndex < days.length; dayIndex++)
        days[dayIndex].copyWith(
          sortOrder: dayIndex,
          exercises: [
            for (
              var exerciseIndex = 0;
              exerciseIndex < days[dayIndex].exercises.length;
              exerciseIndex++
            )
              days[dayIndex].exercises[exerciseIndex].copyWith(
                sortOrder: exerciseIndex,
                sets: [
                  for (
                    var setIndex = 0;
                    setIndex <
                        days[dayIndex].exercises[exerciseIndex].sets.length;
                    setIndex++
                  )
                    days[dayIndex].exercises[exerciseIndex].sets[setIndex]
                        .copyWith(sortOrder: setIndex),
                ],
              ),
          ],
        ),
    ];
    final nextIndex = _progression.keepCurrentDay(
      normalized,
      snapshot.currentCycleIndex,
    );
    await _local.saveCycle(normalized);
    await _local.saveCycleIndex(nextIndex);
    final updated = await _local.loadSnapshot();
    await _sync.pushSnapshot(updated);
    return updated;
  }

  List<T> _move<T>(List<T> items, int oldIndex, int newIndex) {
    final copy = [...items];
    final targetIndex = newIndex > oldIndex ? newIndex - 1 : newIndex;
    final item = copy.removeAt(oldIndex);
    copy.insert(targetIndex, item);
    return copy;
  }

  WorkoutExercise _exercise({
    required String dayId,
    required String name,
    required int sortOrder,
    required int restSeconds,
    required List<int> reps,
  }) {
    final exerciseId = _uuid.v4();
    return WorkoutExercise(
      id: exerciseId,
      dayId: dayId,
      name: name,
      sortOrder: sortOrder,
      restSeconds: restSeconds,
      sets: [
        for (var index = 0; index < reps.length; index++)
          WorkoutSet(
            id: _uuid.v4(),
            exerciseId: exerciseId,
            sortOrder: index,
            targetReps: reps[index],
          ),
      ],
    );
  }

  List<WorkoutDay> _seedCycle() {
    final dayNames = ['Chest', 'Legs', 'Back'];
    final seed = [
      [
        ('Bench Press', 90, [8, 8, 6, 6]),
        ('Incline Dumbbell Press', 60, [12, 10, 10]),
        ('Cable Fly', 60, [15, 15, 12]),
      ],
      [
        ('Squats', 90, [10, 10, 8, 8]),
        ('Romanian Deadlift', 60, [12, 12, 10]),
        ('Leg Press', 60, [15, 15, 12]),
      ],
      [
        ('Pull-Ups', 90, [8, 7, 6, 6]),
        ('Barbell Row', 60, [10, 10, 8]),
        ('Lat Pulldown', 60, [12, 12, 10]),
      ],
    ];

    return [
      for (var dayIndex = 0; dayIndex < seed.length; dayIndex++)
        () {
          final dayId = _uuid.v4();
          return WorkoutDay(
            id: dayId,
            name: dayNames[dayIndex],
            sortOrder: dayIndex,
            exercises: [
              for (
                var exerciseIndex = 0;
                exerciseIndex < seed[dayIndex].length;
                exerciseIndex++
              )
                _exercise(
                  dayId: dayId,
                  name: seed[dayIndex][exerciseIndex].$1,
                  sortOrder: exerciseIndex,
                  restSeconds: seed[dayIndex][exerciseIndex].$2,
                  reps: seed[dayIndex][exerciseIndex].$3,
                ),
            ],
          );
        }(),
    ];
  }
}
