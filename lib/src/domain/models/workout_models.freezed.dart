// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkoutSet {

 String get id; String get exerciseId; int get sortOrder; int get targetReps; double get weightKg;
/// Create a copy of WorkoutSet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutSetCopyWith<WorkoutSet> get copyWith => _$WorkoutSetCopyWithImpl<WorkoutSet>(this as WorkoutSet, _$identity);

  /// Serializes this WorkoutSet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutSet&&(identical(other.id, id) || other.id == id)&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.targetReps, targetReps) || other.targetReps == targetReps)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,exerciseId,sortOrder,targetReps,weightKg);

@override
String toString() {
  return 'WorkoutSet(id: $id, exerciseId: $exerciseId, sortOrder: $sortOrder, targetReps: $targetReps, weightKg: $weightKg)';
}


}

/// @nodoc
abstract mixin class $WorkoutSetCopyWith<$Res>  {
  factory $WorkoutSetCopyWith(WorkoutSet value, $Res Function(WorkoutSet) _then) = _$WorkoutSetCopyWithImpl;
@useResult
$Res call({
 String id, String exerciseId, int sortOrder, int targetReps, double weightKg
});




}
/// @nodoc
class _$WorkoutSetCopyWithImpl<$Res>
    implements $WorkoutSetCopyWith<$Res> {
  _$WorkoutSetCopyWithImpl(this._self, this._then);

  final WorkoutSet _self;
  final $Res Function(WorkoutSet) _then;

/// Create a copy of WorkoutSet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? exerciseId = null,Object? sortOrder = null,Object? targetReps = null,Object? weightKg = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,targetReps: null == targetReps ? _self.targetReps : targetReps // ignore: cast_nullable_to_non_nullable
as int,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkoutSet].
extension WorkoutSetPatterns on WorkoutSet {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutSet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutSet() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutSet value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutSet():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutSet value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutSet() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String exerciseId,  int sortOrder,  int targetReps,  double weightKg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutSet() when $default != null:
return $default(_that.id,_that.exerciseId,_that.sortOrder,_that.targetReps,_that.weightKg);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String exerciseId,  int sortOrder,  int targetReps,  double weightKg)  $default,) {final _that = this;
switch (_that) {
case _WorkoutSet():
return $default(_that.id,_that.exerciseId,_that.sortOrder,_that.targetReps,_that.weightKg);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String exerciseId,  int sortOrder,  int targetReps,  double weightKg)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutSet() when $default != null:
return $default(_that.id,_that.exerciseId,_that.sortOrder,_that.targetReps,_that.weightKg);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkoutSet implements WorkoutSet {
  const _WorkoutSet({required this.id, required this.exerciseId, required this.sortOrder, required this.targetReps, this.weightKg = 0.0});
  factory _WorkoutSet.fromJson(Map<String, dynamic> json) => _$WorkoutSetFromJson(json);

@override final  String id;
@override final  String exerciseId;
@override final  int sortOrder;
@override final  int targetReps;
@override@JsonKey() final  double weightKg;

/// Create a copy of WorkoutSet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutSetCopyWith<_WorkoutSet> get copyWith => __$WorkoutSetCopyWithImpl<_WorkoutSet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkoutSetToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutSet&&(identical(other.id, id) || other.id == id)&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.targetReps, targetReps) || other.targetReps == targetReps)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,exerciseId,sortOrder,targetReps,weightKg);

@override
String toString() {
  return 'WorkoutSet(id: $id, exerciseId: $exerciseId, sortOrder: $sortOrder, targetReps: $targetReps, weightKg: $weightKg)';
}


}

/// @nodoc
abstract mixin class _$WorkoutSetCopyWith<$Res> implements $WorkoutSetCopyWith<$Res> {
  factory _$WorkoutSetCopyWith(_WorkoutSet value, $Res Function(_WorkoutSet) _then) = __$WorkoutSetCopyWithImpl;
@override @useResult
$Res call({
 String id, String exerciseId, int sortOrder, int targetReps, double weightKg
});




}
/// @nodoc
class __$WorkoutSetCopyWithImpl<$Res>
    implements _$WorkoutSetCopyWith<$Res> {
  __$WorkoutSetCopyWithImpl(this._self, this._then);

  final _WorkoutSet _self;
  final $Res Function(_WorkoutSet) _then;

/// Create a copy of WorkoutSet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? exerciseId = null,Object? sortOrder = null,Object? targetReps = null,Object? weightKg = null,}) {
  return _then(_WorkoutSet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,targetReps: null == targetReps ? _self.targetReps : targetReps // ignore: cast_nullable_to_non_nullable
as int,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$WorkoutExercise {

 String get id; String get dayId; String get name; int get sortOrder; int get restSeconds; List<WorkoutSet> get sets; String? get youtubeUrl; String? get notes;
/// Create a copy of WorkoutExercise
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutExerciseCopyWith<WorkoutExercise> get copyWith => _$WorkoutExerciseCopyWithImpl<WorkoutExercise>(this as WorkoutExercise, _$identity);

  /// Serializes this WorkoutExercise to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.dayId, dayId) || other.dayId == dayId)&&(identical(other.name, name) || other.name == name)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.restSeconds, restSeconds) || other.restSeconds == restSeconds)&&const DeepCollectionEquality().equals(other.sets, sets)&&(identical(other.youtubeUrl, youtubeUrl) || other.youtubeUrl == youtubeUrl)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,dayId,name,sortOrder,restSeconds,const DeepCollectionEquality().hash(sets),youtubeUrl,notes);

@override
String toString() {
  return 'WorkoutExercise(id: $id, dayId: $dayId, name: $name, sortOrder: $sortOrder, restSeconds: $restSeconds, sets: $sets, youtubeUrl: $youtubeUrl, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $WorkoutExerciseCopyWith<$Res>  {
  factory $WorkoutExerciseCopyWith(WorkoutExercise value, $Res Function(WorkoutExercise) _then) = _$WorkoutExerciseCopyWithImpl;
@useResult
$Res call({
 String id, String dayId, String name, int sortOrder, int restSeconds, List<WorkoutSet> sets, String? youtubeUrl, String? notes
});




}
/// @nodoc
class _$WorkoutExerciseCopyWithImpl<$Res>
    implements $WorkoutExerciseCopyWith<$Res> {
  _$WorkoutExerciseCopyWithImpl(this._self, this._then);

  final WorkoutExercise _self;
  final $Res Function(WorkoutExercise) _then;

/// Create a copy of WorkoutExercise
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dayId = null,Object? name = null,Object? sortOrder = null,Object? restSeconds = null,Object? sets = null,Object? youtubeUrl = freezed,Object? notes = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dayId: null == dayId ? _self.dayId : dayId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,restSeconds: null == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as List<WorkoutSet>,youtubeUrl: freezed == youtubeUrl ? _self.youtubeUrl : youtubeUrl // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkoutExercise].
extension WorkoutExercisePatterns on WorkoutExercise {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutExercise value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutExercise() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutExercise value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutExercise():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutExercise value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutExercise() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String dayId,  String name,  int sortOrder,  int restSeconds,  List<WorkoutSet> sets,  String? youtubeUrl,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutExercise() when $default != null:
return $default(_that.id,_that.dayId,_that.name,_that.sortOrder,_that.restSeconds,_that.sets,_that.youtubeUrl,_that.notes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String dayId,  String name,  int sortOrder,  int restSeconds,  List<WorkoutSet> sets,  String? youtubeUrl,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _WorkoutExercise():
return $default(_that.id,_that.dayId,_that.name,_that.sortOrder,_that.restSeconds,_that.sets,_that.youtubeUrl,_that.notes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String dayId,  String name,  int sortOrder,  int restSeconds,  List<WorkoutSet> sets,  String? youtubeUrl,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutExercise() when $default != null:
return $default(_that.id,_that.dayId,_that.name,_that.sortOrder,_that.restSeconds,_that.sets,_that.youtubeUrl,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkoutExercise implements WorkoutExercise {
  const _WorkoutExercise({required this.id, required this.dayId, required this.name, required this.sortOrder, this.restSeconds = 60, final  List<WorkoutSet> sets = const <WorkoutSet>[], this.youtubeUrl, this.notes}): _sets = sets;
  factory _WorkoutExercise.fromJson(Map<String, dynamic> json) => _$WorkoutExerciseFromJson(json);

@override final  String id;
@override final  String dayId;
@override final  String name;
@override final  int sortOrder;
@override@JsonKey() final  int restSeconds;
 final  List<WorkoutSet> _sets;
@override@JsonKey() List<WorkoutSet> get sets {
  if (_sets is EqualUnmodifiableListView) return _sets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sets);
}

@override final  String? youtubeUrl;
@override final  String? notes;

/// Create a copy of WorkoutExercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutExerciseCopyWith<_WorkoutExercise> get copyWith => __$WorkoutExerciseCopyWithImpl<_WorkoutExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkoutExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.dayId, dayId) || other.dayId == dayId)&&(identical(other.name, name) || other.name == name)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.restSeconds, restSeconds) || other.restSeconds == restSeconds)&&const DeepCollectionEquality().equals(other._sets, _sets)&&(identical(other.youtubeUrl, youtubeUrl) || other.youtubeUrl == youtubeUrl)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,dayId,name,sortOrder,restSeconds,const DeepCollectionEquality().hash(_sets),youtubeUrl,notes);

@override
String toString() {
  return 'WorkoutExercise(id: $id, dayId: $dayId, name: $name, sortOrder: $sortOrder, restSeconds: $restSeconds, sets: $sets, youtubeUrl: $youtubeUrl, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$WorkoutExerciseCopyWith<$Res> implements $WorkoutExerciseCopyWith<$Res> {
  factory _$WorkoutExerciseCopyWith(_WorkoutExercise value, $Res Function(_WorkoutExercise) _then) = __$WorkoutExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String dayId, String name, int sortOrder, int restSeconds, List<WorkoutSet> sets, String? youtubeUrl, String? notes
});




}
/// @nodoc
class __$WorkoutExerciseCopyWithImpl<$Res>
    implements _$WorkoutExerciseCopyWith<$Res> {
  __$WorkoutExerciseCopyWithImpl(this._self, this._then);

  final _WorkoutExercise _self;
  final $Res Function(_WorkoutExercise) _then;

/// Create a copy of WorkoutExercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dayId = null,Object? name = null,Object? sortOrder = null,Object? restSeconds = null,Object? sets = null,Object? youtubeUrl = freezed,Object? notes = freezed,}) {
  return _then(_WorkoutExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dayId: null == dayId ? _self.dayId : dayId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,restSeconds: null == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int,sets: null == sets ? _self._sets : sets // ignore: cast_nullable_to_non_nullable
as List<WorkoutSet>,youtubeUrl: freezed == youtubeUrl ? _self.youtubeUrl : youtubeUrl // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WorkoutDay {

 String get id; String get name; int get sortOrder; List<WorkoutExercise> get exercises;
/// Create a copy of WorkoutDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutDayCopyWith<WorkoutDay> get copyWith => _$WorkoutDayCopyWithImpl<WorkoutDay>(this as WorkoutDay, _$identity);

  /// Serializes this WorkoutDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutDay&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&const DeepCollectionEquality().equals(other.exercises, exercises));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,sortOrder,const DeepCollectionEquality().hash(exercises));

@override
String toString() {
  return 'WorkoutDay(id: $id, name: $name, sortOrder: $sortOrder, exercises: $exercises)';
}


}

/// @nodoc
abstract mixin class $WorkoutDayCopyWith<$Res>  {
  factory $WorkoutDayCopyWith(WorkoutDay value, $Res Function(WorkoutDay) _then) = _$WorkoutDayCopyWithImpl;
@useResult
$Res call({
 String id, String name, int sortOrder, List<WorkoutExercise> exercises
});




}
/// @nodoc
class _$WorkoutDayCopyWithImpl<$Res>
    implements $WorkoutDayCopyWith<$Res> {
  _$WorkoutDayCopyWithImpl(this._self, this._then);

  final WorkoutDay _self;
  final $Res Function(WorkoutDay) _then;

/// Create a copy of WorkoutDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? sortOrder = null,Object? exercises = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,exercises: null == exercises ? _self.exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<WorkoutExercise>,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkoutDay].
extension WorkoutDayPatterns on WorkoutDay {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutDay() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutDay value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutDay():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutDay value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutDay() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int sortOrder,  List<WorkoutExercise> exercises)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutDay() when $default != null:
return $default(_that.id,_that.name,_that.sortOrder,_that.exercises);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int sortOrder,  List<WorkoutExercise> exercises)  $default,) {final _that = this;
switch (_that) {
case _WorkoutDay():
return $default(_that.id,_that.name,_that.sortOrder,_that.exercises);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int sortOrder,  List<WorkoutExercise> exercises)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutDay() when $default != null:
return $default(_that.id,_that.name,_that.sortOrder,_that.exercises);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkoutDay implements WorkoutDay {
  const _WorkoutDay({required this.id, required this.name, required this.sortOrder, final  List<WorkoutExercise> exercises = const <WorkoutExercise>[]}): _exercises = exercises;
  factory _WorkoutDay.fromJson(Map<String, dynamic> json) => _$WorkoutDayFromJson(json);

@override final  String id;
@override final  String name;
@override final  int sortOrder;
 final  List<WorkoutExercise> _exercises;
@override@JsonKey() List<WorkoutExercise> get exercises {
  if (_exercises is EqualUnmodifiableListView) return _exercises;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exercises);
}


/// Create a copy of WorkoutDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutDayCopyWith<_WorkoutDay> get copyWith => __$WorkoutDayCopyWithImpl<_WorkoutDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkoutDayToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutDay&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&const DeepCollectionEquality().equals(other._exercises, _exercises));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,sortOrder,const DeepCollectionEquality().hash(_exercises));

@override
String toString() {
  return 'WorkoutDay(id: $id, name: $name, sortOrder: $sortOrder, exercises: $exercises)';
}


}

/// @nodoc
abstract mixin class _$WorkoutDayCopyWith<$Res> implements $WorkoutDayCopyWith<$Res> {
  factory _$WorkoutDayCopyWith(_WorkoutDay value, $Res Function(_WorkoutDay) _then) = __$WorkoutDayCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int sortOrder, List<WorkoutExercise> exercises
});




}
/// @nodoc
class __$WorkoutDayCopyWithImpl<$Res>
    implements _$WorkoutDayCopyWith<$Res> {
  __$WorkoutDayCopyWithImpl(this._self, this._then);

  final _WorkoutDay _self;
  final $Res Function(_WorkoutDay) _then;

/// Create a copy of WorkoutDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? sortOrder = null,Object? exercises = null,}) {
  return _then(_WorkoutDay(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,exercises: null == exercises ? _self._exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<WorkoutExercise>,
  ));
}


}


/// @nodoc
mixin _$SetLog {

 String get id; String get historyEntryId; String get exerciseId; String get exerciseName; int get setOrder; int get reps; double get weightKg;
/// Create a copy of SetLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetLogCopyWith<SetLog> get copyWith => _$SetLogCopyWithImpl<SetLog>(this as SetLog, _$identity);

  /// Serializes this SetLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetLog&&(identical(other.id, id) || other.id == id)&&(identical(other.historyEntryId, historyEntryId) || other.historyEntryId == historyEntryId)&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&(identical(other.exerciseName, exerciseName) || other.exerciseName == exerciseName)&&(identical(other.setOrder, setOrder) || other.setOrder == setOrder)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,historyEntryId,exerciseId,exerciseName,setOrder,reps,weightKg);

@override
String toString() {
  return 'SetLog(id: $id, historyEntryId: $historyEntryId, exerciseId: $exerciseId, exerciseName: $exerciseName, setOrder: $setOrder, reps: $reps, weightKg: $weightKg)';
}


}

/// @nodoc
abstract mixin class $SetLogCopyWith<$Res>  {
  factory $SetLogCopyWith(SetLog value, $Res Function(SetLog) _then) = _$SetLogCopyWithImpl;
@useResult
$Res call({
 String id, String historyEntryId, String exerciseId, String exerciseName, int setOrder, int reps, double weightKg
});




}
/// @nodoc
class _$SetLogCopyWithImpl<$Res>
    implements $SetLogCopyWith<$Res> {
  _$SetLogCopyWithImpl(this._self, this._then);

  final SetLog _self;
  final $Res Function(SetLog) _then;

/// Create a copy of SetLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? historyEntryId = null,Object? exerciseId = null,Object? exerciseName = null,Object? setOrder = null,Object? reps = null,Object? weightKg = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,historyEntryId: null == historyEntryId ? _self.historyEntryId : historyEntryId // ignore: cast_nullable_to_non_nullable
as String,exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,exerciseName: null == exerciseName ? _self.exerciseName : exerciseName // ignore: cast_nullable_to_non_nullable
as String,setOrder: null == setOrder ? _self.setOrder : setOrder // ignore: cast_nullable_to_non_nullable
as int,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SetLog].
extension SetLogPatterns on SetLog {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SetLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SetLog() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SetLog value)  $default,){
final _that = this;
switch (_that) {
case _SetLog():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SetLog value)?  $default,){
final _that = this;
switch (_that) {
case _SetLog() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String historyEntryId,  String exerciseId,  String exerciseName,  int setOrder,  int reps,  double weightKg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SetLog() when $default != null:
return $default(_that.id,_that.historyEntryId,_that.exerciseId,_that.exerciseName,_that.setOrder,_that.reps,_that.weightKg);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String historyEntryId,  String exerciseId,  String exerciseName,  int setOrder,  int reps,  double weightKg)  $default,) {final _that = this;
switch (_that) {
case _SetLog():
return $default(_that.id,_that.historyEntryId,_that.exerciseId,_that.exerciseName,_that.setOrder,_that.reps,_that.weightKg);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String historyEntryId,  String exerciseId,  String exerciseName,  int setOrder,  int reps,  double weightKg)?  $default,) {final _that = this;
switch (_that) {
case _SetLog() when $default != null:
return $default(_that.id,_that.historyEntryId,_that.exerciseId,_that.exerciseName,_that.setOrder,_that.reps,_that.weightKg);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SetLog implements SetLog {
  const _SetLog({required this.id, required this.historyEntryId, required this.exerciseId, required this.exerciseName, required this.setOrder, required this.reps, required this.weightKg});
  factory _SetLog.fromJson(Map<String, dynamic> json) => _$SetLogFromJson(json);

@override final  String id;
@override final  String historyEntryId;
@override final  String exerciseId;
@override final  String exerciseName;
@override final  int setOrder;
@override final  int reps;
@override final  double weightKg;

/// Create a copy of SetLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetLogCopyWith<_SetLog> get copyWith => __$SetLogCopyWithImpl<_SetLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SetLogToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetLog&&(identical(other.id, id) || other.id == id)&&(identical(other.historyEntryId, historyEntryId) || other.historyEntryId == historyEntryId)&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&(identical(other.exerciseName, exerciseName) || other.exerciseName == exerciseName)&&(identical(other.setOrder, setOrder) || other.setOrder == setOrder)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,historyEntryId,exerciseId,exerciseName,setOrder,reps,weightKg);

@override
String toString() {
  return 'SetLog(id: $id, historyEntryId: $historyEntryId, exerciseId: $exerciseId, exerciseName: $exerciseName, setOrder: $setOrder, reps: $reps, weightKg: $weightKg)';
}


}

/// @nodoc
abstract mixin class _$SetLogCopyWith<$Res> implements $SetLogCopyWith<$Res> {
  factory _$SetLogCopyWith(_SetLog value, $Res Function(_SetLog) _then) = __$SetLogCopyWithImpl;
@override @useResult
$Res call({
 String id, String historyEntryId, String exerciseId, String exerciseName, int setOrder, int reps, double weightKg
});




}
/// @nodoc
class __$SetLogCopyWithImpl<$Res>
    implements _$SetLogCopyWith<$Res> {
  __$SetLogCopyWithImpl(this._self, this._then);

  final _SetLog _self;
  final $Res Function(_SetLog) _then;

/// Create a copy of SetLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? historyEntryId = null,Object? exerciseId = null,Object? exerciseName = null,Object? setOrder = null,Object? reps = null,Object? weightKg = null,}) {
  return _then(_SetLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,historyEntryId: null == historyEntryId ? _self.historyEntryId : historyEntryId // ignore: cast_nullable_to_non_nullable
as String,exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,exerciseName: null == exerciseName ? _self.exerciseName : exerciseName // ignore: cast_nullable_to_non_nullable
as String,setOrder: null == setOrder ? _self.setOrder : setOrder // ignore: cast_nullable_to_non_nullable
as int,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$WorkoutHistoryEntry {

 String get id; String get workoutDayId; String get workoutDayName; DateTime get completedAt; int get totalSets; int get totalReps; int get durationMinutes; String? get notes; List<SetLog> get setLogs;
/// Create a copy of WorkoutHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutHistoryEntryCopyWith<WorkoutHistoryEntry> get copyWith => _$WorkoutHistoryEntryCopyWithImpl<WorkoutHistoryEntry>(this as WorkoutHistoryEntry, _$identity);

  /// Serializes this WorkoutHistoryEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutHistoryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.workoutDayId, workoutDayId) || other.workoutDayId == workoutDayId)&&(identical(other.workoutDayName, workoutDayName) || other.workoutDayName == workoutDayName)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.totalSets, totalSets) || other.totalSets == totalSets)&&(identical(other.totalReps, totalReps) || other.totalReps == totalReps)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.setLogs, setLogs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,workoutDayId,workoutDayName,completedAt,totalSets,totalReps,durationMinutes,notes,const DeepCollectionEquality().hash(setLogs));

@override
String toString() {
  return 'WorkoutHistoryEntry(id: $id, workoutDayId: $workoutDayId, workoutDayName: $workoutDayName, completedAt: $completedAt, totalSets: $totalSets, totalReps: $totalReps, durationMinutes: $durationMinutes, notes: $notes, setLogs: $setLogs)';
}


}

/// @nodoc
abstract mixin class $WorkoutHistoryEntryCopyWith<$Res>  {
  factory $WorkoutHistoryEntryCopyWith(WorkoutHistoryEntry value, $Res Function(WorkoutHistoryEntry) _then) = _$WorkoutHistoryEntryCopyWithImpl;
@useResult
$Res call({
 String id, String workoutDayId, String workoutDayName, DateTime completedAt, int totalSets, int totalReps, int durationMinutes, String? notes, List<SetLog> setLogs
});




}
/// @nodoc
class _$WorkoutHistoryEntryCopyWithImpl<$Res>
    implements $WorkoutHistoryEntryCopyWith<$Res> {
  _$WorkoutHistoryEntryCopyWithImpl(this._self, this._then);

  final WorkoutHistoryEntry _self;
  final $Res Function(WorkoutHistoryEntry) _then;

/// Create a copy of WorkoutHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? workoutDayId = null,Object? workoutDayName = null,Object? completedAt = null,Object? totalSets = null,Object? totalReps = null,Object? durationMinutes = null,Object? notes = freezed,Object? setLogs = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,workoutDayId: null == workoutDayId ? _self.workoutDayId : workoutDayId // ignore: cast_nullable_to_non_nullable
as String,workoutDayName: null == workoutDayName ? _self.workoutDayName : workoutDayName // ignore: cast_nullable_to_non_nullable
as String,completedAt: null == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime,totalSets: null == totalSets ? _self.totalSets : totalSets // ignore: cast_nullable_to_non_nullable
as int,totalReps: null == totalReps ? _self.totalReps : totalReps // ignore: cast_nullable_to_non_nullable
as int,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,setLogs: null == setLogs ? _self.setLogs : setLogs // ignore: cast_nullable_to_non_nullable
as List<SetLog>,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkoutHistoryEntry].
extension WorkoutHistoryEntryPatterns on WorkoutHistoryEntry {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutHistoryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutHistoryEntry() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutHistoryEntry value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutHistoryEntry():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutHistoryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutHistoryEntry() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String workoutDayId,  String workoutDayName,  DateTime completedAt,  int totalSets,  int totalReps,  int durationMinutes,  String? notes,  List<SetLog> setLogs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutHistoryEntry() when $default != null:
return $default(_that.id,_that.workoutDayId,_that.workoutDayName,_that.completedAt,_that.totalSets,_that.totalReps,_that.durationMinutes,_that.notes,_that.setLogs);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String workoutDayId,  String workoutDayName,  DateTime completedAt,  int totalSets,  int totalReps,  int durationMinutes,  String? notes,  List<SetLog> setLogs)  $default,) {final _that = this;
switch (_that) {
case _WorkoutHistoryEntry():
return $default(_that.id,_that.workoutDayId,_that.workoutDayName,_that.completedAt,_that.totalSets,_that.totalReps,_that.durationMinutes,_that.notes,_that.setLogs);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String workoutDayId,  String workoutDayName,  DateTime completedAt,  int totalSets,  int totalReps,  int durationMinutes,  String? notes,  List<SetLog> setLogs)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutHistoryEntry() when $default != null:
return $default(_that.id,_that.workoutDayId,_that.workoutDayName,_that.completedAt,_that.totalSets,_that.totalReps,_that.durationMinutes,_that.notes,_that.setLogs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkoutHistoryEntry implements WorkoutHistoryEntry {
  const _WorkoutHistoryEntry({required this.id, required this.workoutDayId, required this.workoutDayName, required this.completedAt, required this.totalSets, required this.totalReps, required this.durationMinutes, this.notes, final  List<SetLog> setLogs = const <SetLog>[]}): _setLogs = setLogs;
  factory _WorkoutHistoryEntry.fromJson(Map<String, dynamic> json) => _$WorkoutHistoryEntryFromJson(json);

@override final  String id;
@override final  String workoutDayId;
@override final  String workoutDayName;
@override final  DateTime completedAt;
@override final  int totalSets;
@override final  int totalReps;
@override final  int durationMinutes;
@override final  String? notes;
 final  List<SetLog> _setLogs;
@override@JsonKey() List<SetLog> get setLogs {
  if (_setLogs is EqualUnmodifiableListView) return _setLogs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_setLogs);
}


/// Create a copy of WorkoutHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutHistoryEntryCopyWith<_WorkoutHistoryEntry> get copyWith => __$WorkoutHistoryEntryCopyWithImpl<_WorkoutHistoryEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkoutHistoryEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutHistoryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.workoutDayId, workoutDayId) || other.workoutDayId == workoutDayId)&&(identical(other.workoutDayName, workoutDayName) || other.workoutDayName == workoutDayName)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.totalSets, totalSets) || other.totalSets == totalSets)&&(identical(other.totalReps, totalReps) || other.totalReps == totalReps)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other._setLogs, _setLogs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,workoutDayId,workoutDayName,completedAt,totalSets,totalReps,durationMinutes,notes,const DeepCollectionEquality().hash(_setLogs));

@override
String toString() {
  return 'WorkoutHistoryEntry(id: $id, workoutDayId: $workoutDayId, workoutDayName: $workoutDayName, completedAt: $completedAt, totalSets: $totalSets, totalReps: $totalReps, durationMinutes: $durationMinutes, notes: $notes, setLogs: $setLogs)';
}


}

/// @nodoc
abstract mixin class _$WorkoutHistoryEntryCopyWith<$Res> implements $WorkoutHistoryEntryCopyWith<$Res> {
  factory _$WorkoutHistoryEntryCopyWith(_WorkoutHistoryEntry value, $Res Function(_WorkoutHistoryEntry) _then) = __$WorkoutHistoryEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String workoutDayId, String workoutDayName, DateTime completedAt, int totalSets, int totalReps, int durationMinutes, String? notes, List<SetLog> setLogs
});




}
/// @nodoc
class __$WorkoutHistoryEntryCopyWithImpl<$Res>
    implements _$WorkoutHistoryEntryCopyWith<$Res> {
  __$WorkoutHistoryEntryCopyWithImpl(this._self, this._then);

  final _WorkoutHistoryEntry _self;
  final $Res Function(_WorkoutHistoryEntry) _then;

/// Create a copy of WorkoutHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? workoutDayId = null,Object? workoutDayName = null,Object? completedAt = null,Object? totalSets = null,Object? totalReps = null,Object? durationMinutes = null,Object? notes = freezed,Object? setLogs = null,}) {
  return _then(_WorkoutHistoryEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,workoutDayId: null == workoutDayId ? _self.workoutDayId : workoutDayId // ignore: cast_nullable_to_non_nullable
as String,workoutDayName: null == workoutDayName ? _self.workoutDayName : workoutDayName // ignore: cast_nullable_to_non_nullable
as String,completedAt: null == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime,totalSets: null == totalSets ? _self.totalSets : totalSets // ignore: cast_nullable_to_non_nullable
as int,totalReps: null == totalReps ? _self.totalReps : totalReps // ignore: cast_nullable_to_non_nullable
as int,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,setLogs: null == setLogs ? _self._setLogs : setLogs // ignore: cast_nullable_to_non_nullable
as List<SetLog>,
  ));
}


}


/// @nodoc
mixin _$UserSettings {

 bool get morningReminderEnabled; bool get nightReminderEnabled; int get morningHour; int get morningMinute; int get nightHour; int get nightMinute; int get defaultRestSeconds;
/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSettingsCopyWith<UserSettings> get copyWith => _$UserSettingsCopyWithImpl<UserSettings>(this as UserSettings, _$identity);

  /// Serializes this UserSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSettings&&(identical(other.morningReminderEnabled, morningReminderEnabled) || other.morningReminderEnabled == morningReminderEnabled)&&(identical(other.nightReminderEnabled, nightReminderEnabled) || other.nightReminderEnabled == nightReminderEnabled)&&(identical(other.morningHour, morningHour) || other.morningHour == morningHour)&&(identical(other.morningMinute, morningMinute) || other.morningMinute == morningMinute)&&(identical(other.nightHour, nightHour) || other.nightHour == nightHour)&&(identical(other.nightMinute, nightMinute) || other.nightMinute == nightMinute)&&(identical(other.defaultRestSeconds, defaultRestSeconds) || other.defaultRestSeconds == defaultRestSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,morningReminderEnabled,nightReminderEnabled,morningHour,morningMinute,nightHour,nightMinute,defaultRestSeconds);

@override
String toString() {
  return 'UserSettings(morningReminderEnabled: $morningReminderEnabled, nightReminderEnabled: $nightReminderEnabled, morningHour: $morningHour, morningMinute: $morningMinute, nightHour: $nightHour, nightMinute: $nightMinute, defaultRestSeconds: $defaultRestSeconds)';
}


}

/// @nodoc
abstract mixin class $UserSettingsCopyWith<$Res>  {
  factory $UserSettingsCopyWith(UserSettings value, $Res Function(UserSettings) _then) = _$UserSettingsCopyWithImpl;
@useResult
$Res call({
 bool morningReminderEnabled, bool nightReminderEnabled, int morningHour, int morningMinute, int nightHour, int nightMinute, int defaultRestSeconds
});




}
/// @nodoc
class _$UserSettingsCopyWithImpl<$Res>
    implements $UserSettingsCopyWith<$Res> {
  _$UserSettingsCopyWithImpl(this._self, this._then);

  final UserSettings _self;
  final $Res Function(UserSettings) _then;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? morningReminderEnabled = null,Object? nightReminderEnabled = null,Object? morningHour = null,Object? morningMinute = null,Object? nightHour = null,Object? nightMinute = null,Object? defaultRestSeconds = null,}) {
  return _then(_self.copyWith(
morningReminderEnabled: null == morningReminderEnabled ? _self.morningReminderEnabled : morningReminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,nightReminderEnabled: null == nightReminderEnabled ? _self.nightReminderEnabled : nightReminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,morningHour: null == morningHour ? _self.morningHour : morningHour // ignore: cast_nullable_to_non_nullable
as int,morningMinute: null == morningMinute ? _self.morningMinute : morningMinute // ignore: cast_nullable_to_non_nullable
as int,nightHour: null == nightHour ? _self.nightHour : nightHour // ignore: cast_nullable_to_non_nullable
as int,nightMinute: null == nightMinute ? _self.nightMinute : nightMinute // ignore: cast_nullable_to_non_nullable
as int,defaultRestSeconds: null == defaultRestSeconds ? _self.defaultRestSeconds : defaultRestSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UserSettings].
extension UserSettingsPatterns on UserSettings {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSettings value)  $default,){
final _that = this;
switch (_that) {
case _UserSettings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSettings value)?  $default,){
final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool morningReminderEnabled,  bool nightReminderEnabled,  int morningHour,  int morningMinute,  int nightHour,  int nightMinute,  int defaultRestSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that.morningReminderEnabled,_that.nightReminderEnabled,_that.morningHour,_that.morningMinute,_that.nightHour,_that.nightMinute,_that.defaultRestSeconds);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool morningReminderEnabled,  bool nightReminderEnabled,  int morningHour,  int morningMinute,  int nightHour,  int nightMinute,  int defaultRestSeconds)  $default,) {final _that = this;
switch (_that) {
case _UserSettings():
return $default(_that.morningReminderEnabled,_that.nightReminderEnabled,_that.morningHour,_that.morningMinute,_that.nightHour,_that.nightMinute,_that.defaultRestSeconds);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool morningReminderEnabled,  bool nightReminderEnabled,  int morningHour,  int morningMinute,  int nightHour,  int nightMinute,  int defaultRestSeconds)?  $default,) {final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that.morningReminderEnabled,_that.nightReminderEnabled,_that.morningHour,_that.morningMinute,_that.nightHour,_that.nightMinute,_that.defaultRestSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserSettings implements UserSettings {
  const _UserSettings({this.morningReminderEnabled = true, this.nightReminderEnabled = true, this.morningHour = 7, this.morningMinute = 0, this.nightHour = 20, this.nightMinute = 0, this.defaultRestSeconds = 60});
  factory _UserSettings.fromJson(Map<String, dynamic> json) => _$UserSettingsFromJson(json);

@override@JsonKey() final  bool morningReminderEnabled;
@override@JsonKey() final  bool nightReminderEnabled;
@override@JsonKey() final  int morningHour;
@override@JsonKey() final  int morningMinute;
@override@JsonKey() final  int nightHour;
@override@JsonKey() final  int nightMinute;
@override@JsonKey() final  int defaultRestSeconds;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSettingsCopyWith<_UserSettings> get copyWith => __$UserSettingsCopyWithImpl<_UserSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSettings&&(identical(other.morningReminderEnabled, morningReminderEnabled) || other.morningReminderEnabled == morningReminderEnabled)&&(identical(other.nightReminderEnabled, nightReminderEnabled) || other.nightReminderEnabled == nightReminderEnabled)&&(identical(other.morningHour, morningHour) || other.morningHour == morningHour)&&(identical(other.morningMinute, morningMinute) || other.morningMinute == morningMinute)&&(identical(other.nightHour, nightHour) || other.nightHour == nightHour)&&(identical(other.nightMinute, nightMinute) || other.nightMinute == nightMinute)&&(identical(other.defaultRestSeconds, defaultRestSeconds) || other.defaultRestSeconds == defaultRestSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,morningReminderEnabled,nightReminderEnabled,morningHour,morningMinute,nightHour,nightMinute,defaultRestSeconds);

@override
String toString() {
  return 'UserSettings(morningReminderEnabled: $morningReminderEnabled, nightReminderEnabled: $nightReminderEnabled, morningHour: $morningHour, morningMinute: $morningMinute, nightHour: $nightHour, nightMinute: $nightMinute, defaultRestSeconds: $defaultRestSeconds)';
}


}

/// @nodoc
abstract mixin class _$UserSettingsCopyWith<$Res> implements $UserSettingsCopyWith<$Res> {
  factory _$UserSettingsCopyWith(_UserSettings value, $Res Function(_UserSettings) _then) = __$UserSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool morningReminderEnabled, bool nightReminderEnabled, int morningHour, int morningMinute, int nightHour, int nightMinute, int defaultRestSeconds
});




}
/// @nodoc
class __$UserSettingsCopyWithImpl<$Res>
    implements _$UserSettingsCopyWith<$Res> {
  __$UserSettingsCopyWithImpl(this._self, this._then);

  final _UserSettings _self;
  final $Res Function(_UserSettings) _then;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? morningReminderEnabled = null,Object? nightReminderEnabled = null,Object? morningHour = null,Object? morningMinute = null,Object? nightHour = null,Object? nightMinute = null,Object? defaultRestSeconds = null,}) {
  return _then(_UserSettings(
morningReminderEnabled: null == morningReminderEnabled ? _self.morningReminderEnabled : morningReminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,nightReminderEnabled: null == nightReminderEnabled ? _self.nightReminderEnabled : nightReminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,morningHour: null == morningHour ? _self.morningHour : morningHour // ignore: cast_nullable_to_non_nullable
as int,morningMinute: null == morningMinute ? _self.morningMinute : morningMinute // ignore: cast_nullable_to_non_nullable
as int,nightHour: null == nightHour ? _self.nightHour : nightHour // ignore: cast_nullable_to_non_nullable
as int,nightMinute: null == nightMinute ? _self.nightMinute : nightMinute // ignore: cast_nullable_to_non_nullable
as int,defaultRestSeconds: null == defaultRestSeconds ? _self.defaultRestSeconds : defaultRestSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WorkoutSnapshot {

 List<WorkoutDay> get days; List<WorkoutHistoryEntry> get history; UserSettings get settings; int get currentCycleIndex; String? get completedDateKey;
/// Create a copy of WorkoutSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutSnapshotCopyWith<WorkoutSnapshot> get copyWith => _$WorkoutSnapshotCopyWithImpl<WorkoutSnapshot>(this as WorkoutSnapshot, _$identity);

  /// Serializes this WorkoutSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutSnapshot&&const DeepCollectionEquality().equals(other.days, days)&&const DeepCollectionEquality().equals(other.history, history)&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.currentCycleIndex, currentCycleIndex) || other.currentCycleIndex == currentCycleIndex)&&(identical(other.completedDateKey, completedDateKey) || other.completedDateKey == completedDateKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(days),const DeepCollectionEquality().hash(history),settings,currentCycleIndex,completedDateKey);

@override
String toString() {
  return 'WorkoutSnapshot(days: $days, history: $history, settings: $settings, currentCycleIndex: $currentCycleIndex, completedDateKey: $completedDateKey)';
}


}

/// @nodoc
abstract mixin class $WorkoutSnapshotCopyWith<$Res>  {
  factory $WorkoutSnapshotCopyWith(WorkoutSnapshot value, $Res Function(WorkoutSnapshot) _then) = _$WorkoutSnapshotCopyWithImpl;
@useResult
$Res call({
 List<WorkoutDay> days, List<WorkoutHistoryEntry> history, UserSettings settings, int currentCycleIndex, String? completedDateKey
});


$UserSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$WorkoutSnapshotCopyWithImpl<$Res>
    implements $WorkoutSnapshotCopyWith<$Res> {
  _$WorkoutSnapshotCopyWithImpl(this._self, this._then);

  final WorkoutSnapshot _self;
  final $Res Function(WorkoutSnapshot) _then;

/// Create a copy of WorkoutSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? history = null,Object? settings = null,Object? currentCycleIndex = null,Object? completedDateKey = freezed,}) {
  return _then(_self.copyWith(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<WorkoutDay>,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<WorkoutHistoryEntry>,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as UserSettings,currentCycleIndex: null == currentCycleIndex ? _self.currentCycleIndex : currentCycleIndex // ignore: cast_nullable_to_non_nullable
as int,completedDateKey: freezed == completedDateKey ? _self.completedDateKey : completedDateKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of WorkoutSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserSettingsCopyWith<$Res> get settings {
  
  return $UserSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkoutSnapshot].
extension WorkoutSnapshotPatterns on WorkoutSnapshot {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutSnapshot() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutSnapshot():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutSnapshot() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WorkoutDay> days,  List<WorkoutHistoryEntry> history,  UserSettings settings,  int currentCycleIndex,  String? completedDateKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutSnapshot() when $default != null:
return $default(_that.days,_that.history,_that.settings,_that.currentCycleIndex,_that.completedDateKey);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WorkoutDay> days,  List<WorkoutHistoryEntry> history,  UserSettings settings,  int currentCycleIndex,  String? completedDateKey)  $default,) {final _that = this;
switch (_that) {
case _WorkoutSnapshot():
return $default(_that.days,_that.history,_that.settings,_that.currentCycleIndex,_that.completedDateKey);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WorkoutDay> days,  List<WorkoutHistoryEntry> history,  UserSettings settings,  int currentCycleIndex,  String? completedDateKey)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutSnapshot() when $default != null:
return $default(_that.days,_that.history,_that.settings,_that.currentCycleIndex,_that.completedDateKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkoutSnapshot implements WorkoutSnapshot {
  const _WorkoutSnapshot({final  List<WorkoutDay> days = const <WorkoutDay>[], final  List<WorkoutHistoryEntry> history = const <WorkoutHistoryEntry>[], this.settings = const UserSettings(), this.currentCycleIndex = 0, this.completedDateKey}): _days = days,_history = history;
  factory _WorkoutSnapshot.fromJson(Map<String, dynamic> json) => _$WorkoutSnapshotFromJson(json);

 final  List<WorkoutDay> _days;
@override@JsonKey() List<WorkoutDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  List<WorkoutHistoryEntry> _history;
@override@JsonKey() List<WorkoutHistoryEntry> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

@override@JsonKey() final  UserSettings settings;
@override@JsonKey() final  int currentCycleIndex;
@override final  String? completedDateKey;

/// Create a copy of WorkoutSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutSnapshotCopyWith<_WorkoutSnapshot> get copyWith => __$WorkoutSnapshotCopyWithImpl<_WorkoutSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkoutSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutSnapshot&&const DeepCollectionEquality().equals(other._days, _days)&&const DeepCollectionEquality().equals(other._history, _history)&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.currentCycleIndex, currentCycleIndex) || other.currentCycleIndex == currentCycleIndex)&&(identical(other.completedDateKey, completedDateKey) || other.completedDateKey == completedDateKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_history),settings,currentCycleIndex,completedDateKey);

@override
String toString() {
  return 'WorkoutSnapshot(days: $days, history: $history, settings: $settings, currentCycleIndex: $currentCycleIndex, completedDateKey: $completedDateKey)';
}


}

/// @nodoc
abstract mixin class _$WorkoutSnapshotCopyWith<$Res> implements $WorkoutSnapshotCopyWith<$Res> {
  factory _$WorkoutSnapshotCopyWith(_WorkoutSnapshot value, $Res Function(_WorkoutSnapshot) _then) = __$WorkoutSnapshotCopyWithImpl;
@override @useResult
$Res call({
 List<WorkoutDay> days, List<WorkoutHistoryEntry> history, UserSettings settings, int currentCycleIndex, String? completedDateKey
});


@override $UserSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$WorkoutSnapshotCopyWithImpl<$Res>
    implements _$WorkoutSnapshotCopyWith<$Res> {
  __$WorkoutSnapshotCopyWithImpl(this._self, this._then);

  final _WorkoutSnapshot _self;
  final $Res Function(_WorkoutSnapshot) _then;

/// Create a copy of WorkoutSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? history = null,Object? settings = null,Object? currentCycleIndex = null,Object? completedDateKey = freezed,}) {
  return _then(_WorkoutSnapshot(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<WorkoutDay>,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<WorkoutHistoryEntry>,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as UserSettings,currentCycleIndex: null == currentCycleIndex ? _self.currentCycleIndex : currentCycleIndex // ignore: cast_nullable_to_non_nullable
as int,completedDateKey: freezed == completedDateKey ? _self.completedDateKey : completedDateKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of WorkoutSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserSettingsCopyWith<$Res> get settings {
  
  return $UserSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc
mixin _$WorkoutState {

 bool get isLoading; String? get errorMessage; List<WorkoutDay> get days; List<WorkoutHistoryEntry> get history; UserSettings get settings; int get currentCycleIndex; String? get completedDateKey;
/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutStateCopyWith<WorkoutState> get copyWith => _$WorkoutStateCopyWithImpl<WorkoutState>(this as WorkoutState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkoutState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.days, days)&&const DeepCollectionEquality().equals(other.history, history)&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.currentCycleIndex, currentCycleIndex) || other.currentCycleIndex == currentCycleIndex)&&(identical(other.completedDateKey, completedDateKey) || other.completedDateKey == completedDateKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,errorMessage,const DeepCollectionEquality().hash(days),const DeepCollectionEquality().hash(history),settings,currentCycleIndex,completedDateKey);

@override
String toString() {
  return 'WorkoutState(isLoading: $isLoading, errorMessage: $errorMessage, days: $days, history: $history, settings: $settings, currentCycleIndex: $currentCycleIndex, completedDateKey: $completedDateKey)';
}


}

/// @nodoc
abstract mixin class $WorkoutStateCopyWith<$Res>  {
  factory $WorkoutStateCopyWith(WorkoutState value, $Res Function(WorkoutState) _then) = _$WorkoutStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, String? errorMessage, List<WorkoutDay> days, List<WorkoutHistoryEntry> history, UserSettings settings, int currentCycleIndex, String? completedDateKey
});


$UserSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$WorkoutStateCopyWithImpl<$Res>
    implements $WorkoutStateCopyWith<$Res> {
  _$WorkoutStateCopyWithImpl(this._self, this._then);

  final WorkoutState _self;
  final $Res Function(WorkoutState) _then;

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? errorMessage = freezed,Object? days = null,Object? history = null,Object? settings = null,Object? currentCycleIndex = null,Object? completedDateKey = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<WorkoutDay>,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<WorkoutHistoryEntry>,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as UserSettings,currentCycleIndex: null == currentCycleIndex ? _self.currentCycleIndex : currentCycleIndex // ignore: cast_nullable_to_non_nullable
as int,completedDateKey: freezed == completedDateKey ? _self.completedDateKey : completedDateKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserSettingsCopyWith<$Res> get settings {
  
  return $UserSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkoutState].
extension WorkoutStatePatterns on WorkoutState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkoutState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkoutState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkoutState value)  $default,){
final _that = this;
switch (_that) {
case _WorkoutState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkoutState value)?  $default,){
final _that = this;
switch (_that) {
case _WorkoutState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  String? errorMessage,  List<WorkoutDay> days,  List<WorkoutHistoryEntry> history,  UserSettings settings,  int currentCycleIndex,  String? completedDateKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkoutState() when $default != null:
return $default(_that.isLoading,_that.errorMessage,_that.days,_that.history,_that.settings,_that.currentCycleIndex,_that.completedDateKey);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  String? errorMessage,  List<WorkoutDay> days,  List<WorkoutHistoryEntry> history,  UserSettings settings,  int currentCycleIndex,  String? completedDateKey)  $default,) {final _that = this;
switch (_that) {
case _WorkoutState():
return $default(_that.isLoading,_that.errorMessage,_that.days,_that.history,_that.settings,_that.currentCycleIndex,_that.completedDateKey);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  String? errorMessage,  List<WorkoutDay> days,  List<WorkoutHistoryEntry> history,  UserSettings settings,  int currentCycleIndex,  String? completedDateKey)?  $default,) {final _that = this;
switch (_that) {
case _WorkoutState() when $default != null:
return $default(_that.isLoading,_that.errorMessage,_that.days,_that.history,_that.settings,_that.currentCycleIndex,_that.completedDateKey);case _:
  return null;

}
}

}

/// @nodoc


class _WorkoutState implements WorkoutState {
  const _WorkoutState({this.isLoading = false, this.errorMessage, final  List<WorkoutDay> days = const <WorkoutDay>[], final  List<WorkoutHistoryEntry> history = const <WorkoutHistoryEntry>[], this.settings = const UserSettings(), this.currentCycleIndex = 0, this.completedDateKey}): _days = days,_history = history;
  

@override@JsonKey() final  bool isLoading;
@override final  String? errorMessage;
 final  List<WorkoutDay> _days;
@override@JsonKey() List<WorkoutDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  List<WorkoutHistoryEntry> _history;
@override@JsonKey() List<WorkoutHistoryEntry> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

@override@JsonKey() final  UserSettings settings;
@override@JsonKey() final  int currentCycleIndex;
@override final  String? completedDateKey;

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutStateCopyWith<_WorkoutState> get copyWith => __$WorkoutStateCopyWithImpl<_WorkoutState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkoutState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other._days, _days)&&const DeepCollectionEquality().equals(other._history, _history)&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.currentCycleIndex, currentCycleIndex) || other.currentCycleIndex == currentCycleIndex)&&(identical(other.completedDateKey, completedDateKey) || other.completedDateKey == completedDateKey));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,errorMessage,const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_history),settings,currentCycleIndex,completedDateKey);

@override
String toString() {
  return 'WorkoutState(isLoading: $isLoading, errorMessage: $errorMessage, days: $days, history: $history, settings: $settings, currentCycleIndex: $currentCycleIndex, completedDateKey: $completedDateKey)';
}


}

/// @nodoc
abstract mixin class _$WorkoutStateCopyWith<$Res> implements $WorkoutStateCopyWith<$Res> {
  factory _$WorkoutStateCopyWith(_WorkoutState value, $Res Function(_WorkoutState) _then) = __$WorkoutStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, String? errorMessage, List<WorkoutDay> days, List<WorkoutHistoryEntry> history, UserSettings settings, int currentCycleIndex, String? completedDateKey
});


@override $UserSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$WorkoutStateCopyWithImpl<$Res>
    implements _$WorkoutStateCopyWith<$Res> {
  __$WorkoutStateCopyWithImpl(this._self, this._then);

  final _WorkoutState _self;
  final $Res Function(_WorkoutState) _then;

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? errorMessage = freezed,Object? days = null,Object? history = null,Object? settings = null,Object? currentCycleIndex = null,Object? completedDateKey = freezed,}) {
  return _then(_WorkoutState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<WorkoutDay>,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<WorkoutHistoryEntry>,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as UserSettings,currentCycleIndex: null == currentCycleIndex ? _self.currentCycleIndex : currentCycleIndex // ignore: cast_nullable_to_non_nullable
as int,completedDateKey: freezed == completedDateKey ? _self.completedDateKey : completedDateKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of WorkoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserSettingsCopyWith<$Res> get settings {
  
  return $UserSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
