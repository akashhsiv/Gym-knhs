import '../../domain/models/workout_models.dart';
import 'app_database.dart';
import 'package:sqflite/sqflite.dart';

class WorkoutLocalDataSource {
  WorkoutLocalDataSource(this._database);

  static const _settingsId = 'local';
  static const _cycleIndexKey = 'current_cycle_index';
  static const _completedDateKey = 'completed_date_key';

  final AppDatabase _database;

  Future<bool> hasWorkoutDays() async {
    final db = await _database.instance;
    final rows = await db.rawQuery(
      'SELECT COUNT(*) AS count FROM workout_days',
    );
    return (rows.first['count'] as int) > 0;
  }

  Future<WorkoutSnapshot> loadSnapshot() async {
    final db = await _database.instance;
    final dayRows = await db.query('workout_days', orderBy: 'sort_order ASC');
    final exerciseRows = await db.query('exercises', orderBy: 'sort_order ASC');
    final setRows = await db.query('exercise_sets', orderBy: 'sort_order ASC');
    final historyRows = await db.query(
      'workout_history',
      orderBy: 'completed_at DESC',
      limit: 60,
    );
    final settingsRows = await db.query(
      'user_settings',
      where: 'id = ?',
      whereArgs: [_settingsId],
      limit: 1,
    );
    final metaRows = await db.query('app_meta');

    final setsByExercise = <String, List<WorkoutSet>>{};
    for (final row in setRows) {
      final set = WorkoutSet(
        id: row['id'] as String,
        exerciseId: row['exercise_id'] as String,
        sortOrder: row['sort_order'] as int,
        targetReps: row['target_reps'] as int,
        weightKg: (row['weight_kg'] as num?)?.toDouble() ?? 0.0,
      );
      setsByExercise.putIfAbsent(set.exerciseId, () => []).add(set);
    }

    final exercisesByDay = <String, List<WorkoutExercise>>{};
    for (final row in exerciseRows) {
      final exercise = WorkoutExercise(
        id: row['id'] as String,
        dayId: row['day_id'] as String,
        name: row['name'] as String,
        sortOrder: row['sort_order'] as int,
        restSeconds: row['rest_seconds'] as int,
        youtubeUrl: row['youtube_url'] as String?,
        notes: row['notes'] as String?,
        sets: setsByExercise[row['id'] as String] ?? const [],
      );
      exercisesByDay.putIfAbsent(exercise.dayId, () => []).add(exercise);
    }

    final days = [
      for (final row in dayRows)
        WorkoutDay(
          id: row['id'] as String,
          name: row['name'] as String,
          sortOrder: row['sort_order'] as int,
          exercises: exercisesByDay[row['id'] as String] ?? const [],
        ),
    ];

    final historyIds = historyRows.map((r) => r['id'] as String).toList();
    final setLogsByHistory = <String, List<SetLog>>{};
    if (historyIds.isNotEmpty) {
      final placeholders = historyIds.map((_) => '?').join(',');
      final setLogRows = await db.rawQuery(
        'SELECT * FROM set_logs WHERE history_entry_id IN ($placeholders) ORDER BY set_order ASC',
        historyIds,
      );
      for (final row in setLogRows) {
        final log = SetLog(
          id: row['id'] as String,
          historyEntryId: row['history_entry_id'] as String,
          exerciseId: row['exercise_id'] as String,
          exerciseName: row['exercise_name'] as String,
          setOrder: row['set_order'] as int,
          reps: row['reps'] as int,
          weightKg: (row['weight_kg'] as num).toDouble(),
        );
        setLogsByHistory.putIfAbsent(log.historyEntryId, () => []).add(log);
      }
    }

    final settings = settingsRows.isEmpty
        ? const UserSettings()
        : _settingsFromRow(settingsRows.first);
    final meta = {
      for (final row in metaRows) row['key'] as String: row['value'],
    };

    return WorkoutSnapshot(
      days: days,
      history: [
        for (final row in historyRows)
          WorkoutHistoryEntry(
            id: row['id'] as String,
            workoutDayId: row['workout_day_id'] as String,
            workoutDayName: row['workout_day_name'] as String,
            completedAt: DateTime.parse(row['completed_at'] as String),
            totalSets: row['total_sets'] as int,
            totalReps: row['total_reps'] as int,
            durationMinutes: row['duration_minutes'] as int,
            notes: row['notes'] as String?,
            setLogs: setLogsByHistory[row['id'] as String] ?? const [],
          ),
      ],
      settings: settings,
      currentCycleIndex:
          int.tryParse(meta[_cycleIndexKey] as String? ?? '') ?? 0,
      completedDateKey: meta[_completedDateKey] as String?,
    );
  }

  Future<void> saveCycle(List<WorkoutDay> days) async {
    final db = await _database.instance;
    await db.transaction((txn) async {
      await txn.delete('exercise_sets');
      await txn.delete('exercises');
      await txn.delete('workout_days');

      for (var dayIndex = 0; dayIndex < days.length; dayIndex++) {
        final day = days[dayIndex];
        await txn.insert('workout_days', {
          'id': day.id,
          'name': day.name,
          'sort_order': dayIndex,
        });

        for (
          var exerciseIndex = 0;
          exerciseIndex < day.exercises.length;
          exerciseIndex++
        ) {
          final exercise = day.exercises[exerciseIndex];
          await txn.insert('exercises', {
            'id': exercise.id,
            'day_id': day.id,
            'name': exercise.name,
            'sort_order': exerciseIndex,
            'rest_seconds': exercise.restSeconds,
            'youtube_url': exercise.youtubeUrl,
            'notes': exercise.notes,
          });

          for (var setIndex = 0; setIndex < exercise.sets.length; setIndex++) {
            final set = exercise.sets[setIndex];
            await txn.insert('exercise_sets', {
              'id': set.id,
              'exercise_id': exercise.id,
              'sort_order': setIndex,
              'target_reps': set.targetReps,
              'weight_kg': set.weightKg,
            });
          }
        }
      }
    });
  }

  Future<void> saveHistoryEntry(
    WorkoutHistoryEntry entry,
    List<SetLog> setLogs,
  ) async {
    final db = await _database.instance;
    await db.transaction((txn) async {
      await txn.insert('workout_history', {
        'id': entry.id,
        'workout_day_id': entry.workoutDayId,
        'workout_day_name': entry.workoutDayName,
        'completed_at': entry.completedAt.toIso8601String(),
        'total_sets': entry.totalSets,
        'total_reps': entry.totalReps,
        'duration_minutes': entry.durationMinutes,
        'notes': entry.notes,
      });

      for (final log in setLogs) {
        await txn.insert('set_logs', {
          'id': log.id,
          'history_entry_id': log.historyEntryId,
          'exercise_id': log.exerciseId,
          'exercise_name': log.exerciseName,
          'set_order': log.setOrder,
          'reps': log.reps,
          'weight_kg': log.weightKg,
        });
      }
    });
  }

  /// Returns set logs from the most recent session that included [exerciseId].
  Future<List<SetLog>> loadLastSetLogs(String exerciseId) async {
    final db = await _database.instance;
    final rows = await db.rawQuery('''
SELECT sl.* FROM set_logs sl
INNER JOIN workout_history wh ON wh.id = sl.history_entry_id
WHERE sl.exercise_id = ?
ORDER BY wh.completed_at DESC, sl.set_order ASC
LIMIT 20
''', [exerciseId]);

    if (rows.isEmpty) {
      return const [];
    }

    // Only return logs from the single most recent history entry
    final firstHistoryId = rows.first['history_entry_id'] as String;
    return [
      for (final row in rows)
        if (row['history_entry_id'] == firstHistoryId)
          SetLog(
            id: row['id'] as String,
            historyEntryId: row['history_entry_id'] as String,
            exerciseId: row['exercise_id'] as String,
            exerciseName: row['exercise_name'] as String,
            setOrder: row['set_order'] as int,
            reps: row['reps'] as int,
            weightKg: (row['weight_kg'] as num).toDouble(),
          ),
    ];
  }

  Future<void> saveSettings(UserSettings settings) async {
    final db = await _database.instance;
    await db.insert(
      'user_settings',
      _settingsToRow(settings),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> saveCycleIndex(int index) async {
    await _setMeta(_cycleIndexKey, index.toString());
  }

  Future<void> saveCompletedDateKey(String? dateKey) async {
    await _setMeta(_completedDateKey, dateKey);
  }

  Future<void> resetProgress() async {
    final db = await _database.instance;
    await db.transaction((txn) async {
      await txn.delete('set_logs');
      await txn.delete('workout_history');
      await txn.insert('app_meta', {
        'key': _cycleIndexKey,
        'value': '0',
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      await txn.delete(
        'app_meta',
        where: 'key = ?',
        whereArgs: [_completedDateKey],
      );
    });
  }

  Future<void> _setMeta(String key, String? value) async {
    final db = await _database.instance;
    if (value == null) {
      await db.delete('app_meta', where: 'key = ?', whereArgs: [key]);
      return;
    }
    await db.insert('app_meta', {
      'key': key,
      'value': value,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  UserSettings _settingsFromRow(Map<String, Object?> row) {
    return UserSettings(
      morningReminderEnabled: row['morning_reminder_enabled'] == 1,
      nightReminderEnabled: row['night_reminder_enabled'] == 1,
      morningHour: row['morning_hour'] as int,
      morningMinute: row['morning_minute'] as int,
      nightHour: row['night_hour'] as int,
      nightMinute: row['night_minute'] as int,
      defaultRestSeconds: row['default_rest_seconds'] as int,
    );
  }

  Map<String, Object?> _settingsToRow(UserSettings settings) {
    return {
      'id': _settingsId,
      'morning_reminder_enabled': settings.morningReminderEnabled ? 1 : 0,
      'night_reminder_enabled': settings.nightReminderEnabled ? 1 : 0,
      'morning_hour': settings.morningHour,
      'morning_minute': settings.morningMinute,
      'night_hour': settings.nightHour,
      'night_minute': settings.nightMinute,
      'default_rest_seconds': settings.defaultRestSeconds,
    };
  }
}
