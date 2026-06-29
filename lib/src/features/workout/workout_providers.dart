import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'workout_controller.dart';

final workoutControllerProvider =
    NotifierProvider<WorkoutController, WorkoutState>(WorkoutController.new);
