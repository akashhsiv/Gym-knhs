import 'package:freezed_annotation/freezed_annotation.dart';

part 'workout_models.freezed.dart';
part 'workout_models.g.dart';

@freezed
abstract class WorkoutSet with _$WorkoutSet {
  const factory WorkoutSet({
    required String id,
    required String exerciseId,
    required int sortOrder,
    required int targetReps,
    @Default(0.0) double weightKg,
  }) = _WorkoutSet;

  factory WorkoutSet.fromJson(Map<String, dynamic> json) =>
      _$WorkoutSetFromJson(json);
}

@freezed
abstract class WorkoutExercise with _$WorkoutExercise {
  const factory WorkoutExercise({
    required String id,
    required String dayId,
    required String name,
    required int sortOrder,
    @Default(60) int restSeconds,
    @Default(<WorkoutSet>[]) List<WorkoutSet> sets,
    String? youtubeUrl,
    String? notes,
  }) = _WorkoutExercise;

  factory WorkoutExercise.fromJson(Map<String, dynamic> json) =>
      _$WorkoutExerciseFromJson(json);
}

@freezed
abstract class WorkoutDay with _$WorkoutDay {
  const factory WorkoutDay({
    required String id,
    required String name,
    required int sortOrder,
    @Default(<WorkoutExercise>[]) List<WorkoutExercise> exercises,
  }) = _WorkoutDay;

  factory WorkoutDay.fromJson(Map<String, dynamic> json) =>
      _$WorkoutDayFromJson(json);
}

@freezed
abstract class SetLog with _$SetLog {
  const factory SetLog({
    required String id,
    required String historyEntryId,
    required String exerciseId,
    required String exerciseName,
    required int setOrder,
    required int reps,
    required double weightKg,
  }) = _SetLog;

  factory SetLog.fromJson(Map<String, dynamic> json) =>
      _$SetLogFromJson(json);
}

@freezed
abstract class WorkoutHistoryEntry with _$WorkoutHistoryEntry {
  const factory WorkoutHistoryEntry({
    required String id,
    required String workoutDayId,
    required String workoutDayName,
    required DateTime completedAt,
    required int totalSets,
    required int totalReps,
    required int durationMinutes,
    String? notes,
    @Default(<SetLog>[]) List<SetLog> setLogs,
  }) = _WorkoutHistoryEntry;

  factory WorkoutHistoryEntry.fromJson(Map<String, dynamic> json) =>
      _$WorkoutHistoryEntryFromJson(json);
}

@freezed
abstract class UserSettings with _$UserSettings {
  const factory UserSettings({
    @Default(true) bool morningReminderEnabled,
    @Default(true) bool nightReminderEnabled,
    @Default(7) int morningHour,
    @Default(0) int morningMinute,
    @Default(20) int nightHour,
    @Default(0) int nightMinute,
    @Default(60) int defaultRestSeconds,
  }) = _UserSettings;

  factory UserSettings.fromJson(Map<String, dynamic> json) =>
      _$UserSettingsFromJson(json);
}

@freezed
abstract class WorkoutSnapshot with _$WorkoutSnapshot {
  const factory WorkoutSnapshot({
    @Default(<WorkoutDay>[]) List<WorkoutDay> days,
    @Default(<WorkoutHistoryEntry>[]) List<WorkoutHistoryEntry> history,
    @Default(UserSettings()) UserSettings settings,
    @Default(0) int currentCycleIndex,
    String? completedDateKey,
  }) = _WorkoutSnapshot;

  factory WorkoutSnapshot.fromJson(Map<String, dynamic> json) =>
      _$WorkoutSnapshotFromJson(json);
}

@freezed
abstract class WorkoutState with _$WorkoutState {
  const factory WorkoutState({
    @Default(false) bool isLoading,
    String? errorMessage,
    @Default(<WorkoutDay>[]) List<WorkoutDay> days,
    @Default(<WorkoutHistoryEntry>[]) List<WorkoutHistoryEntry> history,
    @Default(UserSettings()) UserSettings settings,
    @Default(0) int currentCycleIndex,
    String? completedDateKey,
  }) = _WorkoutState;
}
