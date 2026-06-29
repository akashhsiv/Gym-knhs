import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/workout_repository.dart';
import '../notifications/workout_notification_service.dart';

final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  throw UnimplementedError('WorkoutRepository must be provided at bootstrap.');
});

final workoutNotificationServiceProvider = Provider<WorkoutNotificationService>(
  (ref) {
    throw UnimplementedError(
      'WorkoutNotificationService must be provided at bootstrap.',
    );
  },
);
