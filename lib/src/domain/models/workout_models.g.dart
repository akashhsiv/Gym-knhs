// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkoutSet _$WorkoutSetFromJson(Map<String, dynamic> json) => _WorkoutSet(
  id: json['id'] as String,
  exerciseId: json['exerciseId'] as String,
  sortOrder: (json['sortOrder'] as num).toInt(),
  targetReps: (json['targetReps'] as num).toInt(),
  weightKg: (json['weightKg'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$WorkoutSetToJson(_WorkoutSet instance) =>
    <String, dynamic>{
      'id': instance.id,
      'exerciseId': instance.exerciseId,
      'sortOrder': instance.sortOrder,
      'targetReps': instance.targetReps,
      'weightKg': instance.weightKg,
    };

_WorkoutExercise _$WorkoutExerciseFromJson(Map<String, dynamic> json) =>
    _WorkoutExercise(
      id: json['id'] as String,
      dayId: json['dayId'] as String,
      name: json['name'] as String,
      sortOrder: (json['sortOrder'] as num).toInt(),
      restSeconds: (json['restSeconds'] as num?)?.toInt() ?? 60,
      sets:
          (json['sets'] as List<dynamic>?)
              ?.map((e) => WorkoutSet.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <WorkoutSet>[],
      youtubeUrl: json['youtubeUrl'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$WorkoutExerciseToJson(_WorkoutExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'dayId': instance.dayId,
      'name': instance.name,
      'sortOrder': instance.sortOrder,
      'restSeconds': instance.restSeconds,
      'sets': instance.sets,
      'youtubeUrl': instance.youtubeUrl,
      'notes': instance.notes,
    };

_WorkoutDay _$WorkoutDayFromJson(Map<String, dynamic> json) => _WorkoutDay(
  id: json['id'] as String,
  name: json['name'] as String,
  sortOrder: (json['sortOrder'] as num).toInt(),
  exercises:
      (json['exercises'] as List<dynamic>?)
          ?.map((e) => WorkoutExercise.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WorkoutExercise>[],
);

Map<String, dynamic> _$WorkoutDayToJson(_WorkoutDay instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sortOrder': instance.sortOrder,
      'exercises': instance.exercises,
    };

_SetLog _$SetLogFromJson(Map<String, dynamic> json) => _SetLog(
  id: json['id'] as String,
  historyEntryId: json['historyEntryId'] as String,
  exerciseId: json['exerciseId'] as String,
  exerciseName: json['exerciseName'] as String,
  setOrder: (json['setOrder'] as num).toInt(),
  reps: (json['reps'] as num).toInt(),
  weightKg: (json['weightKg'] as num).toDouble(),
);

Map<String, dynamic> _$SetLogToJson(_SetLog instance) => <String, dynamic>{
  'id': instance.id,
  'historyEntryId': instance.historyEntryId,
  'exerciseId': instance.exerciseId,
  'exerciseName': instance.exerciseName,
  'setOrder': instance.setOrder,
  'reps': instance.reps,
  'weightKg': instance.weightKg,
};

_WorkoutHistoryEntry _$WorkoutHistoryEntryFromJson(Map<String, dynamic> json) =>
    _WorkoutHistoryEntry(
      id: json['id'] as String,
      workoutDayId: json['workoutDayId'] as String,
      workoutDayName: json['workoutDayName'] as String,
      completedAt: DateTime.parse(json['completedAt'] as String),
      totalSets: (json['totalSets'] as num).toInt(),
      totalReps: (json['totalReps'] as num).toInt(),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      notes: json['notes'] as String?,
      setLogs:
          (json['setLogs'] as List<dynamic>?)
              ?.map((e) => SetLog.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SetLog>[],
    );

Map<String, dynamic> _$WorkoutHistoryEntryToJson(
  _WorkoutHistoryEntry instance,
) => <String, dynamic>{
  'id': instance.id,
  'workoutDayId': instance.workoutDayId,
  'workoutDayName': instance.workoutDayName,
  'completedAt': instance.completedAt.toIso8601String(),
  'totalSets': instance.totalSets,
  'totalReps': instance.totalReps,
  'durationMinutes': instance.durationMinutes,
  'notes': instance.notes,
  'setLogs': instance.setLogs,
};

_UserSettings _$UserSettingsFromJson(Map<String, dynamic> json) =>
    _UserSettings(
      morningReminderEnabled: json['morningReminderEnabled'] as bool? ?? true,
      nightReminderEnabled: json['nightReminderEnabled'] as bool? ?? true,
      morningHour: (json['morningHour'] as num?)?.toInt() ?? 7,
      morningMinute: (json['morningMinute'] as num?)?.toInt() ?? 0,
      nightHour: (json['nightHour'] as num?)?.toInt() ?? 20,
      nightMinute: (json['nightMinute'] as num?)?.toInt() ?? 0,
      defaultRestSeconds: (json['defaultRestSeconds'] as num?)?.toInt() ?? 60,
    );

Map<String, dynamic> _$UserSettingsToJson(_UserSettings instance) =>
    <String, dynamic>{
      'morningReminderEnabled': instance.morningReminderEnabled,
      'nightReminderEnabled': instance.nightReminderEnabled,
      'morningHour': instance.morningHour,
      'morningMinute': instance.morningMinute,
      'nightHour': instance.nightHour,
      'nightMinute': instance.nightMinute,
      'defaultRestSeconds': instance.defaultRestSeconds,
    };

_WorkoutSnapshot _$WorkoutSnapshotFromJson(Map<String, dynamic> json) =>
    _WorkoutSnapshot(
      days:
          (json['days'] as List<dynamic>?)
              ?.map((e) => WorkoutDay.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <WorkoutDay>[],
      history:
          (json['history'] as List<dynamic>?)
              ?.map(
                (e) => WorkoutHistoryEntry.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WorkoutHistoryEntry>[],
      settings: json['settings'] == null
          ? const UserSettings()
          : UserSettings.fromJson(json['settings'] as Map<String, dynamic>),
      currentCycleIndex: (json['currentCycleIndex'] as num?)?.toInt() ?? 0,
      completedDateKey: json['completedDateKey'] as String?,
    );

Map<String, dynamic> _$WorkoutSnapshotToJson(_WorkoutSnapshot instance) =>
    <String, dynamic>{
      'days': instance.days,
      'history': instance.history,
      'settings': instance.settings,
      'currentCycleIndex': instance.currentCycleIndex,
      'completedDateKey': instance.completedDateKey,
    };
