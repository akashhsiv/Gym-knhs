import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/models/workout_models.dart';

class SupabaseSyncService {
  SupabaseSyncService(this._client);

  final SupabaseClient? _client;

  bool get isConfigured => _client != null;

  Future<void> pushSnapshot(WorkoutSnapshot snapshot) async {
    final client = _client;
    final userId = client?.auth.currentUser?.id;
    if (client == null || userId == null) {
      return;
    }

    await client.from('profiles').upsert({
      'id': userId,
      'current_cycle_index': snapshot.currentCycleIndex,
      'completed_date_key': snapshot.completedDateKey,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    });

    await client.from('user_settings').upsert({
      'user_id': userId,
      ...snapshot.settings.toJson(),
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    });

    for (final day in snapshot.days) {
      await client.from('workout_days').upsert({
        'id': day.id,
        'user_id': userId,
        'name': day.name,
        'sort_order': day.sortOrder,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });

      for (final exercise in day.exercises) {
        await client.from('exercises').upsert({
          'id': exercise.id,
          'user_id': userId,
          'workout_day_id': day.id,
          'name': exercise.name,
          'sort_order': exercise.sortOrder,
          'rest_seconds': exercise.restSeconds,
          'updated_at': DateTime.now().toUtc().toIso8601String(),
        });

        for (final set in exercise.sets) {
          await client.from('sets').upsert({
            'id': set.id,
            'user_id': userId,
            'exercise_id': exercise.id,
            'sort_order': set.sortOrder,
            'target_reps': set.targetReps,
            'updated_at': DateTime.now().toUtc().toIso8601String(),
          });
        }
      }
    }

    for (final history in snapshot.history.take(25)) {
      await client.from('workout_history').upsert({
        'id': history.id,
        'user_id': userId,
        'workout_day_id': history.workoutDayId,
        'workout_day_name': history.workoutDayName,
        'completed_at': history.completedAt.toUtc().toIso8601String(),
        'total_sets': history.totalSets,
        'total_reps': history.totalReps,
        'duration_minutes': history.durationMinutes,
      });
    }
  }
}
