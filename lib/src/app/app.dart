import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/shell/workout_loop_shell.dart';
import 'app_theme.dart';

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const WorkoutLoopShell()),
  ],
);

class WorkoutLoopApp extends ConsumerWidget {
  const WorkoutLoopApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Workout Loop',
      debugShowCheckedModeBanner: false,
      theme: buildWorkoutLoopTheme(),
      routerConfig: _router,
    );
  }
}
