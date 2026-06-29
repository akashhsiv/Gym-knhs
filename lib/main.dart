import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'src/app/app.dart';
import 'src/app/bootstrap.dart';
import 'src/features/workout/workout_dependencies.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final services = await bootstrapWorkoutLoop();

  runApp(
    ProviderScope(
      overrides: [
        workoutRepositoryProvider.overrideWithValue(services.repository),
        workoutNotificationServiceProvider.overrideWithValue(
          services.notificationService,
        ),
      ],
      child: const WorkoutLoopApp(),
    ),
  );
}
