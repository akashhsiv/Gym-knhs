import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

import '../../app/app_theme.dart';
import '../../core/date_keys.dart';
import '../../domain/models/workout_models.dart';
import '../../domain/services/cycle_progression.dart';
import '../workout/workout_providers.dart';

enum _Screen {
  welcome,
  home,
  manageCycle,
  history,
  settings,
  session,
  completed,
}

enum _TabItem { home, workout, history, settings }

class WorkoutLoopShell extends ConsumerStatefulWidget {
  const WorkoutLoopShell({super.key});

  @override
  ConsumerState<WorkoutLoopShell> createState() => _WorkoutLoopShellState();
}

class _WorkoutLoopShellState extends ConsumerState<WorkoutLoopShell> {
  final _progression = const CycleProgression();

  _Screen _screen = _Screen.welcome;
  _TabItem _tab = _TabItem.home;
  Timer? _timer;
  int _exerciseIndex = 0;
  int _setIndex = 0;
  int _restRemaining = 0;
  bool _isResting = false;
  bool _isRestPaused = false;
  DateTime? _sessionStartedAt;
  _SessionSummary? _summary;

  // Per-set weight overrides keyed by "exerciseId:setIndex"
  final Map<String, double> _weightOverrides = {};
  // Completed set logs accumulated during a session
  final List<SetLog> _sessionSetLogs = [];
  // Last-time logs keyed by exerciseId
  final Map<String, List<SetLog>> _lastTimeLogs = {};

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(workoutControllerProvider);

    return Scaffold(
      body: Container(
        color: LoopColors.scaffold,
        child: Center(
          child: _PhoneFrame(
            child: state.isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: LoopColors.primary),
                  )
                : Column(
                    children: [
                      Expanded(child: _buildScreen(state)),
                      if (_hasBottomNav)
                        _BottomNav(
                          active: _tab,
                          onTap: (tab) {
                            setState(() {
                              _tab = tab;
                              _screen = switch (tab) {
                                _TabItem.home => _Screen.home,
                                _TabItem.workout => _Screen.manageCycle,
                                _TabItem.history => _Screen.history,
                                _TabItem.settings => _Screen.settings,
                              };
                            });
                          },
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  bool get _hasBottomNav {
    return switch (_screen) {
      _Screen.home ||
      _Screen.manageCycle ||
      _Screen.history ||
      _Screen.settings => true,
      _ => false,
    };
  }

  Widget _buildScreen(WorkoutState state) {
    final controller = ref.read(workoutControllerProvider.notifier);
    return switch (_screen) {
      _Screen.welcome => _WelcomeScreen(
        onStart: () => setState(() {
          _tab = _TabItem.workout;
          _screen = _Screen.manageCycle;
        }),
        onSkip: () => setState(() {
          _tab = _TabItem.home;
          _screen = _Screen.home;
        }),
      ),
      _Screen.home => _HomeScreen(
        state: state,
        currentDay: _progression.currentDay(
          state.days,
          state.currentCycleIndex,
        ),
        nextDay: _progression.nextDay(state.days, state.currentCycleIndex),
        streak: _currentStreak(state),
        completionRate: _completionRate(state),
        todayCompleted: state.completedDateKey == localDateKey(DateTime.now()),
        onStart: () => _beginSession(state),
        onManage: () => setState(() {
          _tab = _TabItem.workout;
          _screen = _Screen.manageCycle;
        }),
      ),
      _Screen.manageCycle => _ManageCycleScreen(
        state: state,
        onAddDay: _showAddDayDialog,
        onRenameDay: _showRenameDayDialog,
        onDeleteDay: controller.deleteDay,
        onReorderDays: controller.reorderDays,
        onAddExercise: _showAddExerciseDialog,
        onDeleteExercise: controller.deleteExercise,
        onReorderExercises: controller.reorderExercises,
        onAddSet: _showAddSetDialog,
        onEditSet: _showEditSetDialog,
        onDeleteSet: controller.deleteSet,
        onReorderSets: controller.reorderSets,
        onEditExerciseMeta: _showEditExerciseMetaDialog,
      ),
      _Screen.history => _HistoryScreen(
        state: state,
        streak: _currentStreak(state),
      ),
      _Screen.settings => _SettingsScreen(
        settings: state.settings,
        onChanged: controller.updateSettings,
        onReset: controller.resetProgress,
        onManageCycle: () => setState(() {
          _tab = _TabItem.workout;
          _screen = _Screen.manageCycle;
        }),
      ),
      _Screen.session => _SessionScreen(
        state: state,
        exerciseIndex: _exerciseIndex,
        setIndex: _setIndex,
        restRemaining: _restRemaining,
        isResting: _isResting,
        isPaused: _isRestPaused,
        weightOverrides: _weightOverrides,
        lastTimeLogs: _lastTimeLogs,
        onCompleteSet: () => _completeSet(state),
        onSkipExercise: () => _skipExercise(state),
        onSkipRest: () => _finishRest(state),
        onPauseRest: () => setState(() => _isRestPaused = true),
        onResumeRest: () => setState(() => _isRestPaused = false),
        onWeightChanged: (exerciseId, setIndex, weight) {
          setState(() => _weightOverrides['$exerciseId:$setIndex'] = weight);
        },
        onExit: () => setState(() {
          _timer?.cancel();
          _screen = _Screen.home;
          _tab = _TabItem.home;
        }),
      ),
      _Screen.completed => _CompletedScreen(
        summary: _summary,
        onMoveNext: () async {
          await controller.advanceAfterCompletion();
          if (!mounted) {
            return;
          }
          setState(() {
            _tab = _TabItem.home;
            _screen = _Screen.home;
          });
        },
        onRepeat: () => _beginSession(state),
      ),
    };
  }

  int _currentStreak(WorkoutState state) {
    final dates = state.history
        .map((entry) => localDateKey(entry.completedAt))
        .toSet();
    var cursor = DateTime.now();
    var streak = 0;
    while (dates.contains(localDateKey(cursor))) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  double _completionRate(WorkoutState state) {
    if (state.history.isEmpty) {
      return 0;
    }
    return math.min(state.history.take(14).length / 14, 1);
  }

  void _beginSession(WorkoutState state) {
    if (state.days.isEmpty) {
      setState(() {
        _tab = _TabItem.workout;
        _screen = _Screen.manageCycle;
      });
      return;
    }

    _timer?.cancel();
    _weightOverrides.clear();
    _sessionSetLogs.clear();
    _lastTimeLogs.clear();

    setState(() {
      _exerciseIndex = 0;
      _setIndex = 0;
      _restRemaining = 0;
      _isResting = false;
      _isRestPaused = false;
      _sessionStartedAt = DateTime.now();
      _summary = null;
      _screen = _Screen.session;
    });

    final day = _progression.currentDay(state.days, state.currentCycleIndex);
    if (day == null) {
      return;
    }
    for (final exercise in day.exercises) {
      ref
          .read(workoutControllerProvider.notifier)
          .loadLastSetLogs(exercise.id)
          .then((logs) {
            if (mounted && logs.isNotEmpty) {
              setState(() => _lastTimeLogs[exercise.id] = logs);
            }
          });
    }
  }

  double _effectiveWeight(String exerciseId, int setIndex, double defaultWeight) {
    return _weightOverrides['$exerciseId:$setIndex'] ?? defaultWeight;
  }

  void _recordSetLog(WorkoutExercise exercise, int setIndex) {
    final set = exercise.sets[setIndex];
    final weight = _effectiveWeight(exercise.id, setIndex, set.weightKg);
    _sessionSetLogs.add(SetLog(
      id: const Uuid().v4(),
      historyEntryId: '',
      exerciseId: exercise.id,
      exerciseName: exercise.name,
      setOrder: _sessionSetLogs.length,
      reps: set.targetReps,
      weightKg: weight,
    ));
  }

  void _completeSet(WorkoutState state) {
    final day = _progression.currentDay(state.days, state.currentCycleIndex);
    if (day == null || day.exercises.isEmpty) {
      return;
    }

    final exercise = day.exercises[_exerciseIndex];
    _recordSetLog(exercise, _setIndex);

    final isLastSet = _setIndex == exercise.sets.length - 1;
    final isLastExercise = _exerciseIndex == day.exercises.length - 1;

    if (isLastSet && isLastExercise) {
      unawaited(_finishWorkout(day));
      return;
    }

    setState(() {
      _isResting = true;
      _isRestPaused = false;
      _restRemaining = exercise.restSeconds;
    });
    _startRestTimer(state);
  }

  void _startRestTimer(WorkoutState state) {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _isRestPaused) {
        return;
      }
      if (_restRemaining <= 1) {
        _finishRest(state);
        return;
      }
      setState(() => _restRemaining--);
    });
  }

  void _finishRest(WorkoutState state) {
    final day = _progression.currentDay(state.days, state.currentCycleIndex);
    if (day == null || day.exercises.isEmpty) {
      return;
    }

    _timer?.cancel();
    final exercise = day.exercises[_exerciseIndex];
    setState(() {
      if (_setIndex + 1 < exercise.sets.length) {
        _setIndex++;
      } else if (_exerciseIndex + 1 < day.exercises.length) {
        _exerciseIndex++;
        _setIndex = 0;
      }
      _isResting = false;
      _isRestPaused = false;
      _restRemaining = 0;
    });
  }

  void _skipExercise(WorkoutState state) {
    final day = _progression.currentDay(state.days, state.currentCycleIndex);
    if (day == null) {
      return;
    }
    if (_exerciseIndex + 1 >= day.exercises.length) {
      unawaited(_finishWorkout(day));
      return;
    }
    setState(() {
      _exerciseIndex++;
      _setIndex = 0;
      _isResting = false;
      _isRestPaused = false;
      _restRemaining = 0;
    });
  }

  Future<void> _finishWorkout(WorkoutDay day) async {
    _timer?.cancel();
    final started = _sessionStartedAt ?? DateTime.now();
    final duration = math.max(1, DateTime.now().difference(started).inMinutes);

    final logs = List<SetLog>.from(_sessionSetLogs);

    await ref
        .read(workoutControllerProvider.notifier)
        .completeWorkout(
          durationMinutes: duration,
          moveToNextDay: false,
          setLogs: logs,
        );

    if (!mounted) {
      return;
    }

    setState(() {
      _summary = _SessionSummary(
        durationMinutes: duration,
        totalSets: logs.length,
        exerciseCount: day.exercises.length,
      );
      _screen = _Screen.completed;
    });
  }

  Future<void> _showAddDayDialog() async {
    final name = await _textDialog(title: 'New Workout Day', label: 'Day name');
    if (name == null) {
      return;
    }
    await ref.read(workoutControllerProvider.notifier).addDay(name);
  }

  Future<void> _showRenameDayDialog(WorkoutDay day) async {
    final name = await _textDialog(
      title: 'Rename Day',
      label: 'Day name',
      initialValue: day.name,
    );
    if (name == null) {
      return;
    }
    await ref.read(workoutControllerProvider.notifier).renameDay(day.id, name);
  }

  Future<void> _showAddExerciseDialog(WorkoutDay day) async {
    final result = await showDialog<_ExerciseDraft>(
      context: context,
      builder: (context) => const _ExerciseDialog(),
    );
    if (result == null) {
      return;
    }
    await ref
        .read(workoutControllerProvider.notifier)
        .addExercise(
          dayId: day.id,
          name: result.name,
          restSeconds: result.restSeconds,
          reps: result.reps,
        );
  }

  Future<void> _showAddSetDialog({
    required String dayId,
    required String exerciseId,
  }) async {
    final reps = await _numberDialog(title: 'Add Set', label: 'Target reps');
    if (reps == null) {
      return;
    }
    await ref
        .read(workoutControllerProvider.notifier)
        .addSet(dayId: dayId, exerciseId: exerciseId, targetReps: reps);
  }

  Future<void> _showEditSetDialog({
    required String dayId,
    required String exerciseId,
    required WorkoutSet set,
  }) async {
    final reps = await _numberDialog(
      title: 'Edit Set',
      label: 'Target reps',
      initialValue: set.targetReps,
    );
    if (reps == null) {
      return;
    }
    await ref
        .read(workoutControllerProvider.notifier)
        .updateSet(
          dayId: dayId,
          exerciseId: exerciseId,
          setId: set.id,
          targetReps: reps,
        );
  }

  Future<void> _showEditExerciseMetaDialog({
    required String dayId,
    required WorkoutExercise exercise,
  }) async {
    final result = await showDialog<_ExerciseMeta>(
      context: context,
      builder: (context) => _ExerciseMetaDialog(
        youtubeUrl: exercise.youtubeUrl,
        notes: exercise.notes,
      ),
    );
    if (result == null) {
      return;
    }
    await ref
        .read(workoutControllerProvider.notifier)
        .updateExerciseMeta(
          dayId: dayId,
          exerciseId: exercise.id,
          youtubeUrl: result.youtubeUrl?.isEmpty == true
              ? null
              : result.youtubeUrl,
          notes: result.notes?.isEmpty == true ? null : result.notes,
        );
  }

  Future<String?> _textDialog({
    required String title,
    required String label,
    String initialValue = '',
  }) async {
    final controller = TextEditingController(text: initialValue);
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: LoopColors.card,
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(labelText: label),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<int?> _numberDialog({
    required String title,
    required String label,
    int? initialValue,
  }) async {
    final controller = TextEditingController(text: initialValue?.toString());
    final value = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: LoopColors.card,
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(labelText: label),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    return int.tryParse(value ?? '');
  }
}

class _PhoneFrame extends StatelessWidget {
  const _PhoneFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact =
            constraints.maxWidth <= 430 || constraints.maxHeight <= 870;
        return Container(
          width: compact ? double.infinity : 390,
          height: compact ? double.infinity : 844,
          decoration: BoxDecoration(
            color: LoopColors.background,
            borderRadius: BorderRadius.circular(compact ? 0 : 44),
            border: Border.all(
              color: compact ? Colors.transparent : LoopColors.border,
            ),
            boxShadow: compact
                ? null
                : const [
                    BoxShadow(
                      color: Color(0xAA000000),
                      blurRadius: 80,
                      offset: Offset(0, 40),
                    ),
                  ],
          ),
          clipBehavior: Clip.antiAlias,
          child: child,
        );
      },
    );
  }
}

class _WelcomeScreen extends StatelessWidget {
  const _WelcomeScreen({required this.onStart, required this.onSkip});

  final VoidCallback onStart;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _IconBadge(icon: Icons.fitness_center, filled: true),
              const SizedBox(width: 10),
              Text('Workout Loop', style: _brandStyle(18)),
            ],
          ),
          const Spacer(),
          const Center(child: _DumbbellMark()),
          const Spacer(),
          Text('Workout Loop', style: _headlineStyle(42)),
          const SizedBox(height: 12),
          Text(
            'Build your workout once.\nRepeat forever.',
            style: _bodyStyle(15, color: LoopColors.dim, height: 1.6),
          ),
          const SizedBox(height: 36),
          FilledButton(onPressed: onStart, child: const Text('Get Started')),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: TextButton(
              onPressed: onSkip,
              child: Text(
                'Use Sample Cycle',
                style: _bodyStyle(15, weight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen({
    required this.state,
    required this.currentDay,
    required this.nextDay,
    required this.streak,
    required this.completionRate,
    required this.todayCompleted,
    required this.onStart,
    required this.onManage,
  });

  final WorkoutState state;
  final WorkoutDay? currentDay;
  final WorkoutDay? nextDay;
  final int streak;
  final double completionRate;
  final bool todayCompleted;
  final VoidCallback onStart;
  final VoidCallback onManage;

  @override
  Widget build(BuildContext context) {
    final cycleDayNumber = state.days.isEmpty ? 0 : state.currentCycleIndex + 1;
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 20),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_greeting(), style: _bodyStyle(13, color: LoopColors.dim)),
                const SizedBox(height: 2),
                Text('Ready to loop?', style: _headlineStyle(30)),
              ],
            ),
            const _IconBadge(icon: Icons.notifications_none),
          ],
        ),
        const SizedBox(height: 26),
        _LoopCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CURRENT CYCLE DAY',
                style: _labelStyle(color: LoopColors.primary),
              ),
              const SizedBox(height: 10),
              Text(
                currentDay?.name ?? 'Create your first day',
                style: _headlineStyle(40),
              ),
              const SizedBox(height: 8),
              Text(
                'Day $cycleDayNumber of ${math.max(state.days.length, 1)}',
                style: _bodyStyle(14, color: LoopColors.dim),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: currentDay == null ? onManage : onStart,
                      icon: Icon(
                        todayCompleted ? Icons.check : Icons.play_arrow,
                      ),
                      label: Text(
                        todayCompleted ? 'Completed Today' : 'Start Workout',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            _StatCard(
              label: 'Current Streak',
              value: '$streak',
              sub: 'days',
              color: LoopColors.warning,
            ),
            const SizedBox(width: 12),
            _StatCard(
              label: 'Completion Rate',
              value: '${(completionRate * 100).round()}%',
              sub: 'last 14 days',
              color: LoopColors.accent,
            ),
          ],
        ),
        const SizedBox(height: 14),
        _LoopCard(
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 8,
            ),
            leading: const _IconBadge(icon: Icons.trending_up),
            title: Text(
              "Today's Suggested Workout",
              style: _bodyStyle(15, weight: FontWeight.w700),
            ),
            subtitle: Text(
              currentDay == null
                  ? 'Add a workout day to begin'
                  : '${currentDay!.exercises.length} exercises ready',
              style: _bodyStyle(12, color: LoopColors.dim),
            ),
          ),
        ),
        const SizedBox(height: 12),
        _LoopCard(
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 8,
            ),
            leading: const _IconBadge(
              icon: Icons.skip_next,
              color: LoopColors.warning,
            ),
            title: Text(
              'Next Workout Day',
              style: _bodyStyle(15, weight: FontWeight.w700),
            ),
            subtitle: Text(
              nextDay?.name ?? 'No next day yet',
              style: _bodyStyle(12, color: LoopColors.dim),
            ),
          ),
        ),
      ],
    );
  }
}

class _ManageCycleScreen extends StatelessWidget {
  const _ManageCycleScreen({
    required this.state,
    required this.onAddDay,
    required this.onRenameDay,
    required this.onDeleteDay,
    required this.onReorderDays,
    required this.onAddExercise,
    required this.onDeleteExercise,
    required this.onReorderExercises,
    required this.onAddSet,
    required this.onEditSet,
    required this.onDeleteSet,
    required this.onReorderSets,
    required this.onEditExerciseMeta,
  });

  final WorkoutState state;
  final VoidCallback onAddDay;
  final ValueChanged<WorkoutDay> onRenameDay;
  final ValueChanged<String> onDeleteDay;
  final Future<void> Function(int oldIndex, int newIndex) onReorderDays;
  final ValueChanged<WorkoutDay> onAddExercise;
  final Future<void> Function(String dayId, String exerciseId) onDeleteExercise;
  final Future<void> Function(String dayId, int oldIndex, int newIndex)
  onReorderExercises;
  final Future<void> Function({
    required String dayId,
    required String exerciseId,
  })
  onAddSet;
  final Future<void> Function({
    required String dayId,
    required String exerciseId,
    required WorkoutSet set,
  })
  onEditSet;
  final Future<void> Function({
    required String dayId,
    required String exerciseId,
    required String setId,
  })
  onDeleteSet;
  final Future<void> Function({
    required String dayId,
    required String exerciseId,
    required int oldIndex,
    required int newIndex,
  })
  onReorderSets;
  final Future<void> Function({
    required String dayId,
    required WorkoutExercise exercise,
  })
  onEditExerciseMeta;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(24, 40, 24, 16),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('WORKOUT', style: _labelStyle()),
                      const SizedBox(height: 4),
                      Text('Cycle Builder', style: _headlineStyle(30)),
                    ],
                  ),
                ),
                IconButton.filled(
                  onPressed: onAddDay,
                  icon: const Icon(Icons.add),
                  style: IconButton.styleFrom(
                    backgroundColor: LoopColors.primary,
                    foregroundColor: LoopColors.text,
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverReorderableList(
          itemBuilder: (context, index) {
            final day = state.days[index];
            return Padding(
              key: ValueKey(day.id),
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 14),
              child: _DayEditorCard(
                day: day,
                dayNumber: index + 1,
                onRename: () => onRenameDay(day),
                onDelete: () => onDeleteDay(day.id),
                onAddExercise: () => onAddExercise(day),
                onDeleteExercise: (exerciseId) =>
                    onDeleteExercise(day.id, exerciseId),
                onMoveExercise: (oldIndex, newIndex) =>
                    onReorderExercises(day.id, oldIndex, newIndex),
                onAddSet: (exerciseId) =>
                    onAddSet(dayId: day.id, exerciseId: exerciseId),
                onEditSet: (exerciseId, set) =>
                    onEditSet(dayId: day.id, exerciseId: exerciseId, set: set),
                onDeleteSet: (exerciseId, setId) => onDeleteSet(
                  dayId: day.id,
                  exerciseId: exerciseId,
                  setId: setId,
                ),
                onMoveSet: (exerciseId, oldIndex, newIndex) => onReorderSets(
                  dayId: day.id,
                  exerciseId: exerciseId,
                  oldIndex: oldIndex,
                  newIndex: newIndex,
                ),
                onEditExerciseMeta: (exercise) => onEditExerciseMeta(
                  dayId: day.id,
                  exercise: exercise,
                ),
              ),
            );
          },
          itemCount: state.days.length,
          onReorder: onReorderDays,
        ),
        if (state.days.isEmpty)
          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: SliverToBoxAdapter(
              child: _LoopCard(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    const _IconBadge(icon: Icons.add, filled: true),
                    const SizedBox(height: 12),
                    Text(
                      'Create your first cycle day',
                      style: _headlineStyle(24),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Workout progression will follow your custom order forever.',
                      textAlign: TextAlign.center,
                      style: _bodyStyle(13, color: LoopColors.dim),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _DayEditorCard extends StatelessWidget {
  const _DayEditorCard({
    required this.day,
    required this.dayNumber,
    required this.onRename,
    required this.onDelete,
    required this.onAddExercise,
    required this.onDeleteExercise,
    required this.onMoveExercise,
    required this.onAddSet,
    required this.onEditSet,
    required this.onDeleteSet,
    required this.onMoveSet,
    required this.onEditExerciseMeta,
  });

  final WorkoutDay day;
  final int dayNumber;
  final VoidCallback onRename;
  final VoidCallback onDelete;
  final VoidCallback onAddExercise;
  final ValueChanged<String> onDeleteExercise;
  final Future<void> Function(int oldIndex, int newIndex) onMoveExercise;
  final ValueChanged<String> onAddSet;
  final void Function(String exerciseId, WorkoutSet set) onEditSet;
  final void Function(String exerciseId, String setId) onDeleteSet;
  final Future<void> Function(String exerciseId, int oldIndex, int newIndex)
  onMoveSet;
  final ValueChanged<WorkoutExercise> onEditExerciseMeta;

  @override
  Widget build(BuildContext context) {
    return _LoopCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.drag_indicator,
                color: LoopColors.dim.withValues(alpha: .7),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Day $dayNumber',
                      style: _labelStyle(color: LoopColors.primary),
                    ),
                    Text(day.name, style: _headlineStyle(26)),
                  ],
                ),
              ),
              IconButton(
                onPressed: onRename,
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline),
                color: LoopColors.danger,
              ),
            ],
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < day.exercises.length; i++)
            _ExerciseEditorTile(
              exercise: day.exercises[i],
              index: i,
              exerciseCount: day.exercises.length,
              onMoveUp: i == 0 ? null : () => onMoveExercise(i, i - 1),
              onMoveDown: i == day.exercises.length - 1
                  ? null
                  : () => onMoveExercise(i, i + 2),
              onDelete: () => onDeleteExercise(day.exercises[i].id),
              onAddSet: () => onAddSet(day.exercises[i].id),
              onEditSet: (set) => onEditSet(day.exercises[i].id, set),
              onDeleteSet: (setId) => onDeleteSet(day.exercises[i].id, setId),
              onMoveSet: (oldIndex, newIndex) =>
                  onMoveSet(day.exercises[i].id, oldIndex, newIndex),
              onEditMeta: () => onEditExerciseMeta(day.exercises[i]),
            ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onAddExercise,
              icon: const Icon(Icons.add),
              label: const Text('Add Exercise'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExerciseEditorTile extends StatelessWidget {
  const _ExerciseEditorTile({
    required this.exercise,
    required this.index,
    required this.exerciseCount,
    required this.onDelete,
    required this.onAddSet,
    required this.onEditSet,
    required this.onDeleteSet,
    required this.onMoveSet,
    required this.onEditMeta,
    this.onMoveUp,
    this.onMoveDown,
  });

  final WorkoutExercise exercise;
  final int index;
  final int exerciseCount;
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;
  final VoidCallback onDelete;
  final VoidCallback onAddSet;
  final ValueChanged<WorkoutSet> onEditSet;
  final ValueChanged<String> onDeleteSet;
  final Future<void> Function(int oldIndex, int newIndex) onMoveSet;
  final VoidCallback onEditMeta;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: LoopColors.background,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exercise.name,
                      style: _bodyStyle(15, weight: FontWeight.w800),
                    ),
                    Text(
                      '${exercise.sets.length} sets · ${exercise.restSeconds}s rest',
                      style: _bodyStyle(11, color: LoopColors.dim),
                    ),
                    if (exercise.youtubeUrl != null)
                      Row(
                        children: [
                          const Icon(
                            Icons.play_circle_outline,
                            size: 11,
                            color: LoopColors.danger,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            'Video linked',
                            style: _bodyStyle(
                              11,
                              color: LoopColors.danger,
                            ),
                          ),
                        ],
                      ),
                    if (exercise.notes != null && exercise.notes!.isNotEmpty)
                      Text(
                        exercise.notes!,
                        style: _bodyStyle(11, color: LoopColors.dim),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Edit YouTube / notes',
                onPressed: onEditMeta,
                icon: const Icon(Icons.link),
                color: LoopColors.dim,
              ),
              IconButton(
                tooltip: 'Move exercise up',
                onPressed: onMoveUp,
                icon: const Icon(Icons.keyboard_arrow_up),
              ),
              IconButton(
                tooltip: 'Move exercise down',
                onPressed: onMoveDown,
                icon: const Icon(Icons.keyboard_arrow_down),
              ),
              IconButton(
                tooltip: 'Delete exercise',
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline),
                color: LoopColors.danger,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (
                var setIndex = 0;
                setIndex < exercise.sets.length;
                setIndex++
              )
                _SetChip(
                  set: exercise.sets[setIndex],
                  index: setIndex,
                  count: exercise.sets.length,
                  onTap: () => onEditSet(exercise.sets[setIndex]),
                  onDelete: () => onDeleteSet(exercise.sets[setIndex].id),
                  onMoveUp: setIndex == 0
                      ? null
                      : () => onMoveSet(setIndex, setIndex - 1),
                  onMoveDown: setIndex == exercise.sets.length - 1
                      ? null
                      : () => onMoveSet(setIndex, setIndex + 2),
                ),
              ActionChip(
                label: const Text('Add set'),
                avatar: const Icon(Icons.add, size: 16),
                onPressed: onAddSet,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SetChip extends StatelessWidget {
  const _SetChip({
    required this.set,
    required this.index,
    required this.count,
    required this.onTap,
    required this.onDelete,
    this.onMoveUp,
    this.onMoveDown,
  });

  final WorkoutSet set;
  final int index;
  final int count;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        switch (value) {
          case 'edit':
            onTap();
          case 'up':
            onMoveUp?.call();
          case 'down':
            onMoveDown?.call();
          case 'delete':
            onDelete();
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: 'edit', child: Text('Edit reps')),
        if (onMoveUp != null)
          const PopupMenuItem(value: 'up', child: Text('Move left')),
        if (onMoveDown != null)
          const PopupMenuItem(value: 'down', child: Text('Move right')),
        const PopupMenuItem(value: 'delete', child: Text('Delete')),
      ],
      child: Chip(
        label: Text('Set ${index + 1}: ${set.targetReps}'),
        backgroundColor: LoopColors.muted,
        labelStyle: _bodyStyle(12, weight: FontWeight.w700),
      ),
    );
  }
}

class _SessionScreen extends StatelessWidget {
  const _SessionScreen({
    required this.state,
    required this.exerciseIndex,
    required this.setIndex,
    required this.restRemaining,
    required this.isResting,
    required this.isPaused,
    required this.weightOverrides,
    required this.lastTimeLogs,
    required this.onCompleteSet,
    required this.onSkipExercise,
    required this.onSkipRest,
    required this.onPauseRest,
    required this.onResumeRest,
    required this.onWeightChanged,
    required this.onExit,
  });

  final WorkoutState state;
  final int exerciseIndex;
  final int setIndex;
  final int restRemaining;
  final bool isResting;
  final bool isPaused;
  final Map<String, double> weightOverrides;
  final Map<String, List<SetLog>> lastTimeLogs;
  final VoidCallback onCompleteSet;
  final VoidCallback onSkipExercise;
  final VoidCallback onSkipRest;
  final VoidCallback onPauseRest;
  final VoidCallback onResumeRest;
  final void Function(String exerciseId, int setIndex, double weight) onWeightChanged;
  final VoidCallback onExit;

  double _weight(WorkoutExercise exercise, int idx) {
    return weightOverrides['${exercise.id}:$idx'] ?? exercise.sets[idx].weightKg;
  }

  @override
  Widget build(BuildContext context) {
    final day = const CycleProgression().currentDay(
      state.days,
      state.currentCycleIndex,
    );
    if (day == null || day.exercises.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: FilledButton(
            onPressed: onExit,
            child: const Text('Create a workout first'),
          ),
        ),
      );
    }
    final exercise = day.exercises[exerciseIndex];
    final currentSet = exercise.sets[setIndex];
    final currentWeight = _weight(exercise, setIndex);
    final lastLogs = lastTimeLogs[exercise.id] ?? const [];
    final nextExercise = exerciseIndex + 1 < day.exercises.length
        ? day.exercises[exerciseIndex + 1]
        : null;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 42, 24, 28),
      child: isResting
          ? _RestView(
              remaining: restRemaining,
              total: exercise.restSeconds,
              isPaused: isPaused,
              nextLabel: nextExercise == null
                  ? 'Final stretch'
                  : 'Up next: ${nextExercise.name}',
              onPause: onPauseRest,
              onResume: onResumeRest,
              onSkip: onSkipRest,
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: onExit,
                      icon: const Icon(Icons.chevron_left),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        day.name,
                        style: _bodyStyle(14, color: LoopColors.dim),
                      ),
                    ),
                    if (exercise.youtubeUrl != null)
                      IconButton(
                        tooltip: 'Watch reference video',
                        icon: const Icon(
                          Icons.play_circle_outline,
                          color: LoopColors.danger,
                        ),
                        onPressed: () async {
                          final uri = Uri.tryParse(exercise.youtubeUrl!);
                          if (uri != null) {
                            await launchUrl(
                              uri,
                              mode: LaunchMode.externalApplication,
                            );
                          }
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                _LoopCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _IconBadge(icon: Icons.fitness_center),
                      const SizedBox(height: 18),
                      Text(
                        'Exercise ${exerciseIndex + 1} of ${day.exercises.length}',
                        style: _bodyStyle(12, color: LoopColors.dim),
                      ),
                      const SizedBox(height: 8),
                      Text(exercise.name, style: _headlineStyle(36)),
                      if (exercise.notes != null && exercise.notes!.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          exercise.notes!,
                          style: _bodyStyle(12, color: LoopColors.dim),
                        ),
                      ],
                      const SizedBox(height: 22),
                      Row(
                        children: [
                          _MiniMetric(
                            label: 'Set',
                            value: '${setIndex + 1}/${exercise.sets.length}',
                            color: LoopColors.primary,
                          ),
                          const SizedBox(width: 10),
                          _MiniMetric(
                            label: 'Reps',
                            value: '${currentSet.targetReps}',
                          ),
                          const SizedBox(width: 10),
                          _MiniMetric(
                            label: 'Rest',
                            value: '${exercise.restSeconds}s',
                            color: LoopColors.warning,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      // Weight row
                      GestureDetector(
                        onTap: () async {
                          final result = await _showWeightDialog(
                            context,
                            currentWeight,
                          );
                          if (result != null) {
                            onWeightChanged(exercise.id, setIndex, result);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: LoopColors.background,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              Text(
                                currentWeight == 0
                                    ? 'Bodyweight'
                                    : '${_formatWeight(currentWeight)} kg',
                                style: _headlineStyle(
                                  22,
                                  color: LoopColors.primary,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.edit_outlined,
                                size: 16,
                                color: LoopColors.dim,
                              ),
                              const Spacer(),
                              if (lastLogs.isNotEmpty &&
                                  setIndex < lastLogs.length)
                                Text(
                                  'Last: ${_formatWeight(lastLogs[setIndex].weightKg)} kg × ${lastLogs[setIndex].reps}',
                                  style: _bodyStyle(
                                    11,
                                    color: LoopColors.dim,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 7,
                        runSpacing: 7,
                        children: [
                          for (var i = 0; i < exercise.sets.length; i++)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: i < setIndex
                                    ? LoopColors.accent.withValues(alpha: .18)
                                    : i == setIndex
                                    ? LoopColors.primary
                                    : LoopColors.muted,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                '${exercise.sets[i].targetReps}r · ${_formatWeight(_weight(exercise, i))}kg',
                                style: _bodyStyle(
                                  11,
                                  weight: FontWeight.w800,
                                  color: i < setIndex
                                      ? LoopColors.accent
                                      : i == setIndex
                                      ? LoopColors.text
                                      : LoopColors.dim,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (nextExercise != null) ...[
                  const SizedBox(height: 14),
                  _LoopCard(
                    borderRadius: 16,
                    child: ListTile(
                      dense: true,
                      title: Text(
                        'Up next:',
                        style: _bodyStyle(12, color: LoopColors.dim),
                      ),
                      trailing: Text(
                        nextExercise.name,
                        style: _bodyStyle(13, weight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
                const Spacer(),
                FilledButton.icon(
                  onPressed: onCompleteSet,
                  icon: const Icon(Icons.check),
                  label: const Text('Complete Set'),
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: onSkipExercise,
                  icon: const Icon(Icons.skip_next, size: 16),
                  label: const Text('Skip Exercise'),
                  style: TextButton.styleFrom(
                    foregroundColor: LoopColors.dim,
                    minimumSize: const Size.fromHeight(44),
                  ),
                ),
              ],
            ),
    );
  }
}

Future<double?> _showWeightDialog(
  BuildContext context,
  double current,
) async {
  final controller = TextEditingController(
    text: current == 0 ? '' : _formatWeight(current),
  );
  final value = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: LoopColors.card,
      title: const Text('Set Weight'),
      content: TextField(
        controller: controller,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: const InputDecoration(
          labelText: 'Weight (kg)',
          hintText: '0 for bodyweight',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, controller.text),
          child: const Text('Set'),
        ),
      ],
    ),
  );
  if (value == null) {
    return null;
  }
  return double.tryParse(value) ?? 0.0;
}

String _formatWeight(double kg) {
  if (kg == kg.truncateToDouble()) {
    return kg.toInt().toString();
  }
  return kg.toStringAsFixed(1);
}

class _RestView extends StatelessWidget {
  const _RestView({
    required this.remaining,
    required this.total,
    required this.isPaused,
    required this.nextLabel,
    required this.onPause,
    required this.onResume,
    required this.onSkip,
  });

  final int remaining;
  final int total;
  final bool isPaused;
  final String nextLabel;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : remaining / total;
    return Column(
      children: [
        const SizedBox(height: 24),
        Text('REST', style: _labelStyle(color: LoopColors.primary)),
        const SizedBox(height: 34),
        SizedBox(
          width: 190,
          height: 190,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox.expand(
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 9,
                  backgroundColor: LoopColors.border,
                  color: LoopColors.primary,
                  strokeCap: StrokeCap.round,
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_formatSeconds(remaining), style: _headlineStyle(52)),
                  const SizedBox(height: 4),
                  Text(
                    isPaused ? 'PAUSED' : 'REST',
                    style: _bodyStyle(12, color: LoopColors.dim),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        Text(nextLabel, style: _bodyStyle(14, color: LoopColors.dim)),
        const Spacer(),
        FilledButton.icon(
          onPressed: isPaused ? onResume : onPause,
          icon: Icon(isPaused ? Icons.play_arrow : Icons.pause),
          label: Text(isPaused ? 'Resume Rest' : 'Pause Rest'),
        ),
        const SizedBox(height: 10),
        TextButton.icon(
          onPressed: onSkip,
          icon: const Icon(Icons.skip_next, size: 16),
          label: const Text('Skip Rest'),
          style: TextButton.styleFrom(
            foregroundColor: LoopColors.dim,
            minimumSize: const Size.fromHeight(48),
          ),
        ),
      ],
    );
  }
}

class _CompletedScreen extends StatelessWidget {
  const _CompletedScreen({
    required this.summary,
    required this.onMoveNext,
    required this.onRepeat,
  });

  final _SessionSummary? summary;
  final VoidCallback onMoveNext;
  final VoidCallback onRepeat;

  @override
  Widget build(BuildContext context) {
    final data = summary ?? const _SessionSummary();
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 36),
      child: Column(
        children: [
          Container(
            width: 112,
            height: 112,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: LoopColors.accent.withValues(alpha: .12),
            ),
            child: Center(
              child: Container(
                width: 72,
                height: 72,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: LoopColors.accent,
                ),
                child: const Icon(
                  Icons.check,
                  size: 34,
                  color: LoopColors.text,
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),
          Text('GREAT WORK!', style: _labelStyle(color: LoopColors.accent)),
          const SizedBox(height: 8),
          Text(
            'Workout\nCompleted!',
            textAlign: TextAlign.center,
            style: _headlineStyle(36),
          ),
          const SizedBox(height: 36),
          Row(
            children: [
              _StatCard(
                label: 'Duration',
                value: '${data.durationMinutes}m',
                color: LoopColors.primary,
                centered: true,
              ),
              const SizedBox(width: 10),
              _StatCard(
                label: 'Sets Done',
                value: '${data.totalSets}',
                color: LoopColors.accent,
                centered: true,
              ),
              const SizedBox(width: 10),
              _StatCard(
                label: 'Exercises',
                value: '${data.exerciseCount}',
                color: LoopColors.warning,
                centered: true,
              ),
            ],
          ),
          const Spacer(),
          FilledButton(
            onPressed: onMoveNext,
            child: const Text('Move To Next Day'),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: FilledButton.icon(
              onPressed: onRepeat,
              icon: const Icon(Icons.refresh),
              label: const Text('Repeat Current Day'),
              style: FilledButton.styleFrom(
                backgroundColor: LoopColors.muted,
                foregroundColor: LoopColors.dim,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryScreen extends StatelessWidget {
  const _HistoryScreen({required this.state, required this.streak});

  final WorkoutState state;
  final int streak;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final monthDays = DateTime(now.year, now.month + 1, 0).day;
    final completedDays = state.history
        .where(
          (entry) =>
              entry.completedAt.year == now.year &&
              entry.completedAt.month == now.month,
        )
        .map((entry) => entry.completedAt.day)
        .toSet();

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 20),
      children: [
        Row(
          children: [
            Expanded(child: Text('History', style: _headlineStyle(30))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: LoopColors.warning.withValues(alpha: .12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.local_fire_department,
                    size: 15,
                    color: LoopColors.warning,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '$streak Day Streak',
                    style: _bodyStyle(
                      14,
                      color: LoopColors.warning,
                      weight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _LoopCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                DateFormat('MMMM yyyy').format(now),
                style: _bodyStyle(14, weight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                ),
                itemCount: monthDays,
                itemBuilder: (context, index) {
                  final day = index + 1;
                  final completed = completedDays.contains(day);
                  final isToday = day == now.day;
                  return Container(
                    decoration: BoxDecoration(
                      color: completed
                          ? isToday
                                ? LoopColors.primary
                                : LoopColors.accent.withValues(alpha: .18)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(999),
                      border: isToday && !completed
                          ? Border.all(color: LoopColors.primary)
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '$day',
                      style: _bodyStyle(
                        12,
                        color: completed
                            ? isToday
                                  ? LoopColors.text
                                  : LoopColors.accent
                            : LoopColors.dim,
                        weight: completed ? FontWeight.w800 : FontWeight.w500,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text('RECENT SESSIONS', style: _labelStyle()),
        const SizedBox(height: 12),
        for (final entry in state.history.take(12))
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _LoopCard(
              borderRadius: 18,
              child: ListTile(
                leading: const _IconBadge(
                  icon: Icons.check,
                  color: LoopColors.accent,
                ),
                title: Text(
                  '${entry.workoutDayName} Day',
                  style: _bodyStyle(15, weight: FontWeight.w800),
                ),
                subtitle: Text(
                  DateFormat('MMM d, h:mm a').format(entry.completedAt),
                  style: _bodyStyle(12, color: LoopColors.dim),
                ),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: LoopColors.accent.withValues(alpha: .1),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    'Done',
                    style: _bodyStyle(
                      12,
                      color: LoopColors.accent,
                      weight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _SettingsScreen extends StatelessWidget {
  const _SettingsScreen({
    required this.settings,
    required this.onChanged,
    required this.onReset,
    required this.onManageCycle,
  });

  final UserSettings settings;
  final ValueChanged<UserSettings> onChanged;
  final VoidCallback onReset;
  final VoidCallback onManageCycle;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 20),
      children: [
        Text('Settings', style: _headlineStyle(30)),
        const SizedBox(height: 24),
        _SettingsSection(
          title: 'Appearance',
          children: [
            _SettingsTile(
              icon: Icons.dark_mode_outlined,
              label: 'Dark Theme',
              trailing: Switch(value: true, onChanged: (_) {}),
            ),
          ],
        ),
        _SettingsSection(
          title: 'Notifications',
          children: [
            _SettingsTile(
              icon: Icons.wb_sunny_outlined,
              label: 'Morning Reminder',
              subtitle: _formatClock(
                settings.morningHour,
                settings.morningMinute,
              ),
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay(
                    hour: settings.morningHour,
                    minute: settings.morningMinute,
                  ),
                );
                if (picked != null) {
                  onChanged(
                    settings.copyWith(
                      morningHour: picked.hour,
                      morningMinute: picked.minute,
                    ),
                  );
                }
              },
              trailing: Switch(
                value: settings.morningReminderEnabled,
                onChanged: (value) =>
                    onChanged(settings.copyWith(morningReminderEnabled: value)),
              ),
            ),
            _SettingsTile(
              icon: Icons.nights_stay_outlined,
              label: 'Night Reminder',
              subtitle: _formatClock(settings.nightHour, settings.nightMinute),
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay(
                    hour: settings.nightHour,
                    minute: settings.nightMinute,
                  ),
                );
                if (picked != null) {
                  onChanged(
                    settings.copyWith(
                      nightHour: picked.hour,
                      nightMinute: picked.minute,
                    ),
                  );
                }
              },
              trailing: Switch(
                value: settings.nightReminderEnabled,
                onChanged: (value) =>
                    onChanged(settings.copyWith(nightReminderEnabled: value)),
              ),
            ),
          ],
        ),
        _SettingsSection(
          title: 'Workout',
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
              child: Text(
                'Default Rest Timer',
                style: _bodyStyle(15, weight: FontWeight.w700),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                children: [
                  for (final seconds in [30, 60, 90, 120])
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 7),
                        child: ChoiceChip(
                          selected: settings.defaultRestSeconds == seconds,
                          label: Text('${seconds}s'),
                          onSelected: (_) => onChanged(
                            settings.copyWith(defaultRestSeconds: seconds),
                          ),
                          selectedColor: LoopColors.primary,
                          backgroundColor: LoopColors.muted,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            _SettingsTile(
              icon: Icons.fitness_center,
              label: 'Manage Workout Cycle',
              onTap: onManageCycle,
              trailing: const Icon(Icons.chevron_right, color: LoopColors.dim),
            ),
          ],
        ),
        _SettingsSection(
          title: 'Data',
          children: [
            _SettingsTile(
              icon: Icons.refresh,
              label: 'Reset Progress',
              danger: true,
              onTap: onReset,
              trailing: const Icon(
                Icons.chevron_right,
                color: LoopColors.danger,
              ),
            ),
          ],
        ),
        _SettingsSection(
          title: 'About',
          children: [
            _SettingsTile(
              icon: Icons.info_outline,
              label: 'Version 1.0.0',
              trailing: Text(
                'MVP',
                style: _bodyStyle(13, color: LoopColors.dim),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(title.toUpperCase(), style: _labelStyle()),
          ),
          _LoopCard(
            borderRadius: 18,
            padding: EdgeInsets.zero,
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.label,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final color = danger ? LoopColors.danger : LoopColors.text;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            _IconBadge(
              icon: icon,
              color: danger ? LoopColors.danger : LoopColors.dim,
              background: danger
                  ? LoopColors.danger.withValues(alpha: .1)
                  : LoopColors.muted,
              size: 32,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: _bodyStyle(
                      15,
                      color: color,
                      weight: FontWeight.w700,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: _bodyStyle(12, color: LoopColors.dim),
                    ),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.active, required this.onTap});

  final _TabItem active;
  final ValueChanged<_TabItem> onTap;

  @override
  Widget build(BuildContext context) {
    final items = [
      (_TabItem.home, Icons.home_outlined, 'Home'),
      (_TabItem.workout, Icons.fitness_center, 'Workout'),
      (_TabItem.history, Icons.calendar_month_outlined, 'History'),
      (_TabItem.settings, Icons.settings_outlined, 'Settings'),
    ];
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: const BoxDecoration(
        color: LoopColors.background,
        border: Border(top: BorderSide(color: LoopColors.border)),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          color: LoopColors.card,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (final item in items)
              Expanded(
                child: _NavButton(
                  active: active == item.$1,
                  icon: item.$2,
                  label: item.$3,
                  onTap: () => onTap(item.$1),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.active,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final bool active;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: active ? LoopColors.primary.withValues(alpha: .12) : null,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: active ? LoopColors.primary : LoopColors.dim,
              size: 20,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: _bodyStyle(
                10,
                color: active ? LoopColors.primary : LoopColors.dim,
                weight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoopCard extends StatelessWidget {
  const _LoopCard({
    required this.child,
    this.padding = const EdgeInsets.all(0),
    this.borderRadius = 24,
  });

  final Widget child;
  final EdgeInsets padding;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: LoopColors.card,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: LoopColors.border),
      ),
      child: child,
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    this.sub,
    this.color = LoopColors.primary,
    this.centered = false,
  });

  final String label;
  final String value;
  final String? sub;
  final Color color;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: _LoopCard(
        padding: const EdgeInsets.all(14),
        borderRadius: 18,
        child: Column(
          crossAxisAlignment: centered
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: _headlineStyle(centered ? 30 : 28, color: color),
            ),
            if (sub != null)
              Text(sub!, style: _bodyStyle(10, color: LoopColors.dim)),
            const SizedBox(height: 6),
            Text(
              label,
              style: _bodyStyle(
                11,
                color: LoopColors.dim,
                weight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({
    required this.label,
    required this.value,
    this.color = LoopColors.text,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: LoopColors.background,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(value, style: _headlineStyle(24, color: color)),
            const SizedBox(height: 4),
            Text(label, style: _bodyStyle(11, color: LoopColors.dim)),
          ],
        ),
      ),
    );
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({
    required this.icon,
    this.color = LoopColors.primary,
    this.background,
    this.filled = false,
    this.size = 40,
  });

  final IconData icon;
  final Color color;
  final Color? background;
  final bool filled;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color:
            background ??
            (filled
                ? LoopColors.primary
                : LoopColors.primary.withValues(alpha: .12)),
        borderRadius: BorderRadius.circular(size * .3),
      ),
      child: Icon(
        icon,
        size: size * .48,
        color: filled ? LoopColors.text : color,
      ),
    );
  }
}

class _DumbbellMark extends StatelessWidget {
  const _DumbbellMark();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: const Size(260, 220), painter: _DumbbellPainter());
  }
}

class _DumbbellPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = LoopColors.primary.withValues(alpha: .15);
    canvas.drawCircle(center, 90, ringPaint);
    canvas.drawCircle(
      center,
      65,
      ringPaint..color = LoopColors.primary.withValues(alpha: .22),
    );

    final barPaint = Paint()..color = LoopColors.muted;
    final bluePaint = Paint()..color = LoopColors.primary;
    final darkPaint = Paint()..color = LoopColors.secondary;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: 90, height: 14),
        const Radius.circular(7),
      ),
      barPaint,
    );
    for (final rect in [
      Rect.fromLTWH(72, 95, 22, 30),
      Rect.fromLTWH(166, 95, 22, 30),
    ]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(8)),
        bluePaint,
      );
    }
    for (final rect in [
      Rect.fromLTWH(62, 100, 14, 20),
      Rect.fromLTWH(184, 100, 14, 20),
    ]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(6)),
        darkPaint,
      );
    }

    final bolt = Path()
      ..moveTo(138, 64)
      ..lineTo(122, 92)
      ..lineTo(133, 92)
      ..lineTo(118, 136)
      ..lineTo(146, 100)
      ..lineTo(134, 100)
      ..lineTo(148, 64)
      ..close();
    canvas.drawPath(
      bolt,
      bluePaint..color = LoopColors.primary.withValues(alpha: .85),
    );

    final dotPaint = Paint()..color = LoopColors.accent.withValues(alpha: .7);
    canvas.drawCircle(const Offset(54, 68), 4, dotPaint);
    dotPaint.color = LoopColors.warning.withValues(alpha: .7);
    canvas.drawCircle(const Offset(206, 148), 4, dotPaint);
    dotPaint.color = LoopColors.primary.withValues(alpha: .5);
    canvas.drawCircle(const Offset(196, 64), 3, dotPaint);
    canvas.drawCircle(const Offset(64, 152), 3, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ExerciseDialog extends StatefulWidget {
  const _ExerciseDialog();

  @override
  State<_ExerciseDialog> createState() => _ExerciseDialogState();
}

class _ExerciseDialogState extends State<_ExerciseDialog> {
  final _name = TextEditingController();
  final _reps = TextEditingController(text: '12, 10, 8');
  int _restSeconds = 60;

  @override
  void dispose() {
    _name.dispose();
    _reps.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: LoopColors.card,
      title: const Text('Add Exercise'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Exercise name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _reps,
            decoration: const InputDecoration(labelText: 'Sets as reps'),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: [
              for (final seconds in [30, 60, 90, 120])
                ChoiceChip(
                  label: Text('${seconds}s'),
                  selected: _restSeconds == seconds,
                  onSelected: (_) => setState(() => _restSeconds = seconds),
                ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final reps = _reps.text
                .split(',')
                .map((part) => int.tryParse(part.trim()))
                .nonNulls
                .where((rep) => rep > 0)
                .toList();
            Navigator.pop(
              context,
              _ExerciseDraft(
                name: _name.text,
                reps: reps.isEmpty ? [10] : reps,
                restSeconds: _restSeconds,
              ),
            );
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _ExerciseDraft {
  const _ExerciseDraft({
    required this.name,
    required this.reps,
    required this.restSeconds,
  });

  final String name;
  final List<int> reps;
  final int restSeconds;
}

class _ExerciseMeta {
  const _ExerciseMeta({this.youtubeUrl, this.notes});

  final String? youtubeUrl;
  final String? notes;
}

class _ExerciseMetaDialog extends StatefulWidget {
  const _ExerciseMetaDialog({this.youtubeUrl, this.notes});

  final String? youtubeUrl;
  final String? notes;

  @override
  State<_ExerciseMetaDialog> createState() => _ExerciseMetaDialogState();
}

class _ExerciseMetaDialogState extends State<_ExerciseMetaDialog> {
  late final TextEditingController _url;
  late final TextEditingController _notes;

  @override
  void initState() {
    super.initState();
    _url = TextEditingController(text: widget.youtubeUrl ?? '');
    _notes = TextEditingController(text: widget.notes ?? '');
  }

  @override
  void dispose() {
    _url.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: LoopColors.card,
      title: const Text('Exercise Details'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _url,
            autofocus: true,
            keyboardType: TextInputType.url,
            decoration: const InputDecoration(
              labelText: 'YouTube URL',
              hintText: 'https://youtube.com/watch?v=...',
              prefixIcon: Icon(Icons.play_circle_outline, color: LoopColors.danger),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notes,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Notes / cues',
              hintText: 'e.g. Keep elbows tucked',
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(
            context,
            _ExerciseMeta(
              youtubeUrl: _url.text.trim(),
              notes: _notes.text.trim(),
            ),
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _SessionSummary {
  const _SessionSummary({
    this.durationMinutes = 1,
    this.totalSets = 0,
    this.exerciseCount = 0,
  });

  final int durationMinutes;
  final int totalSets;
  final int exerciseCount;
}

TextStyle _headlineStyle(double size, {Color color = LoopColors.text}) {
  return TextStyle(
    fontFamily: 'Barlow',
    fontSize: size,
    height: 1.02,
    fontWeight: FontWeight.w900,
    letterSpacing: 0,
    color: color,
  );
}

TextStyle _brandStyle(double size) {
  return TextStyle(
    fontFamily: 'Barlow',
    fontSize: size,
    fontWeight: FontWeight.w800,
    letterSpacing: 0,
    color: LoopColors.text,
  );
}

TextStyle _bodyStyle(
  double size, {
  Color color = LoopColors.text,
  FontWeight weight = FontWeight.w500,
  double? height,
}) {
  return TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: size,
    fontWeight: weight,
    height: height,
    letterSpacing: 0,
    color: color,
  );
}

TextStyle _labelStyle({Color color = LoopColors.dim}) {
  return _bodyStyle(
    11,
    color: color,
    weight: FontWeight.w800,
  ).copyWith(letterSpacing: .8);
}

String _greeting() {
  final hour = DateTime.now().hour;
  if (hour < 12) {
    return 'Good Morning';
  }
  if (hour < 17) {
    return 'Good Afternoon';
  }
  return 'Good Evening';
}

String _formatSeconds(int seconds) {
  final minutes = seconds ~/ 60;
  final remainder = seconds % 60;
  return '$minutes:${remainder.toString().padLeft(2, '0')}';
}

String _formatClock(int hour, int minute) {
  final period = hour >= 12 ? 'PM' : 'AM';
  final displayHour = hour % 12 == 0 ? 12 : hour % 12;
  return '$displayHour:${minute.toString().padLeft(2, '0')} $period';
}
