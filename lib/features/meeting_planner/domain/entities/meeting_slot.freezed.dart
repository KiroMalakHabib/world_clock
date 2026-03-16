// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meeting_slot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MeetingSlot {

 int get hourUtc; Map<String, int> get localHours; double get overlapScore;
/// Create a copy of MeetingSlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetingSlotCopyWith<MeetingSlot> get copyWith => _$MeetingSlotCopyWithImpl<MeetingSlot>(this as MeetingSlot, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeetingSlot&&(identical(other.hourUtc, hourUtc) || other.hourUtc == hourUtc)&&const DeepCollectionEquality().equals(other.localHours, localHours)&&(identical(other.overlapScore, overlapScore) || other.overlapScore == overlapScore));
}


@override
int get hashCode => Object.hash(runtimeType,hourUtc,const DeepCollectionEquality().hash(localHours),overlapScore);

@override
String toString() {
  return 'MeetingSlot(hourUtc: $hourUtc, localHours: $localHours, overlapScore: $overlapScore)';
}


}

/// @nodoc
abstract mixin class $MeetingSlotCopyWith<$Res>  {
  factory $MeetingSlotCopyWith(MeetingSlot value, $Res Function(MeetingSlot) _then) = _$MeetingSlotCopyWithImpl;
@useResult
$Res call({
 int hourUtc, Map<String, int> localHours, double overlapScore
});




}
/// @nodoc
class _$MeetingSlotCopyWithImpl<$Res>
    implements $MeetingSlotCopyWith<$Res> {
  _$MeetingSlotCopyWithImpl(this._self, this._then);

  final MeetingSlot _self;
  final $Res Function(MeetingSlot) _then;

/// Create a copy of MeetingSlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hourUtc = null,Object? localHours = null,Object? overlapScore = null,}) {
  return _then(_self.copyWith(
hourUtc: null == hourUtc ? _self.hourUtc : hourUtc // ignore: cast_nullable_to_non_nullable
as int,localHours: null == localHours ? _self.localHours : localHours // ignore: cast_nullable_to_non_nullable
as Map<String, int>,overlapScore: null == overlapScore ? _self.overlapScore : overlapScore // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MeetingSlot].
extension MeetingSlotPatterns on MeetingSlot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeetingSlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeetingSlot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeetingSlot value)  $default,){
final _that = this;
switch (_that) {
case _MeetingSlot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeetingSlot value)?  $default,){
final _that = this;
switch (_that) {
case _MeetingSlot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int hourUtc,  Map<String, int> localHours,  double overlapScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeetingSlot() when $default != null:
return $default(_that.hourUtc,_that.localHours,_that.overlapScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int hourUtc,  Map<String, int> localHours,  double overlapScore)  $default,) {final _that = this;
switch (_that) {
case _MeetingSlot():
return $default(_that.hourUtc,_that.localHours,_that.overlapScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int hourUtc,  Map<String, int> localHours,  double overlapScore)?  $default,) {final _that = this;
switch (_that) {
case _MeetingSlot() when $default != null:
return $default(_that.hourUtc,_that.localHours,_that.overlapScore);case _:
  return null;

}
}

}

/// @nodoc


class _MeetingSlot implements MeetingSlot {
  const _MeetingSlot({required this.hourUtc, required final  Map<String, int> localHours, required this.overlapScore}): _localHours = localHours;
  

@override final  int hourUtc;
 final  Map<String, int> _localHours;
@override Map<String, int> get localHours {
  if (_localHours is EqualUnmodifiableMapView) return _localHours;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_localHours);
}

@override final  double overlapScore;

/// Create a copy of MeetingSlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeetingSlotCopyWith<_MeetingSlot> get copyWith => __$MeetingSlotCopyWithImpl<_MeetingSlot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeetingSlot&&(identical(other.hourUtc, hourUtc) || other.hourUtc == hourUtc)&&const DeepCollectionEquality().equals(other._localHours, _localHours)&&(identical(other.overlapScore, overlapScore) || other.overlapScore == overlapScore));
}


@override
int get hashCode => Object.hash(runtimeType,hourUtc,const DeepCollectionEquality().hash(_localHours),overlapScore);

@override
String toString() {
  return 'MeetingSlot(hourUtc: $hourUtc, localHours: $localHours, overlapScore: $overlapScore)';
}


}

/// @nodoc
abstract mixin class _$MeetingSlotCopyWith<$Res> implements $MeetingSlotCopyWith<$Res> {
  factory _$MeetingSlotCopyWith(_MeetingSlot value, $Res Function(_MeetingSlot) _then) = __$MeetingSlotCopyWithImpl;
@override @useResult
$Res call({
 int hourUtc, Map<String, int> localHours, double overlapScore
});




}
/// @nodoc
class __$MeetingSlotCopyWithImpl<$Res>
    implements _$MeetingSlotCopyWith<$Res> {
  __$MeetingSlotCopyWithImpl(this._self, this._then);

  final _MeetingSlot _self;
  final $Res Function(_MeetingSlot) _then;

/// Create a copy of MeetingSlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hourUtc = null,Object? localHours = null,Object? overlapScore = null,}) {
  return _then(_MeetingSlot(
hourUtc: null == hourUtc ? _self.hourUtc : hourUtc // ignore: cast_nullable_to_non_nullable
as int,localHours: null == localHours ? _self._localHours : localHours // ignore: cast_nullable_to_non_nullable
as Map<String, int>,overlapScore: null == overlapScore ? _self.overlapScore : overlapScore // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$Participant {

 String get label; String get timezoneName; int get workStart; int get workEnd;
/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipantCopyWith<Participant> get copyWith => _$ParticipantCopyWithImpl<Participant>(this as Participant, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Participant&&(identical(other.label, label) || other.label == label)&&(identical(other.timezoneName, timezoneName) || other.timezoneName == timezoneName)&&(identical(other.workStart, workStart) || other.workStart == workStart)&&(identical(other.workEnd, workEnd) || other.workEnd == workEnd));
}


@override
int get hashCode => Object.hash(runtimeType,label,timezoneName,workStart,workEnd);

@override
String toString() {
  return 'Participant(label: $label, timezoneName: $timezoneName, workStart: $workStart, workEnd: $workEnd)';
}


}

/// @nodoc
abstract mixin class $ParticipantCopyWith<$Res>  {
  factory $ParticipantCopyWith(Participant value, $Res Function(Participant) _then) = _$ParticipantCopyWithImpl;
@useResult
$Res call({
 String label, String timezoneName, int workStart, int workEnd
});




}
/// @nodoc
class _$ParticipantCopyWithImpl<$Res>
    implements $ParticipantCopyWith<$Res> {
  _$ParticipantCopyWithImpl(this._self, this._then);

  final Participant _self;
  final $Res Function(Participant) _then;

/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? timezoneName = null,Object? workStart = null,Object? workEnd = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,timezoneName: null == timezoneName ? _self.timezoneName : timezoneName // ignore: cast_nullable_to_non_nullable
as String,workStart: null == workStart ? _self.workStart : workStart // ignore: cast_nullable_to_non_nullable
as int,workEnd: null == workEnd ? _self.workEnd : workEnd // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Participant].
extension ParticipantPatterns on Participant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Participant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Participant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Participant value)  $default,){
final _that = this;
switch (_that) {
case _Participant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Participant value)?  $default,){
final _that = this;
switch (_that) {
case _Participant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String timezoneName,  int workStart,  int workEnd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Participant() when $default != null:
return $default(_that.label,_that.timezoneName,_that.workStart,_that.workEnd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String timezoneName,  int workStart,  int workEnd)  $default,) {final _that = this;
switch (_that) {
case _Participant():
return $default(_that.label,_that.timezoneName,_that.workStart,_that.workEnd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String timezoneName,  int workStart,  int workEnd)?  $default,) {final _that = this;
switch (_that) {
case _Participant() when $default != null:
return $default(_that.label,_that.timezoneName,_that.workStart,_that.workEnd);case _:
  return null;

}
}

}

/// @nodoc


class _Participant implements Participant {
  const _Participant({required this.label, required this.timezoneName, this.workStart = 9, this.workEnd = 17});
  

@override final  String label;
@override final  String timezoneName;
@override@JsonKey() final  int workStart;
@override@JsonKey() final  int workEnd;

/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantCopyWith<_Participant> get copyWith => __$ParticipantCopyWithImpl<_Participant>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Participant&&(identical(other.label, label) || other.label == label)&&(identical(other.timezoneName, timezoneName) || other.timezoneName == timezoneName)&&(identical(other.workStart, workStart) || other.workStart == workStart)&&(identical(other.workEnd, workEnd) || other.workEnd == workEnd));
}


@override
int get hashCode => Object.hash(runtimeType,label,timezoneName,workStart,workEnd);

@override
String toString() {
  return 'Participant(label: $label, timezoneName: $timezoneName, workStart: $workStart, workEnd: $workEnd)';
}


}

/// @nodoc
abstract mixin class _$ParticipantCopyWith<$Res> implements $ParticipantCopyWith<$Res> {
  factory _$ParticipantCopyWith(_Participant value, $Res Function(_Participant) _then) = __$ParticipantCopyWithImpl;
@override @useResult
$Res call({
 String label, String timezoneName, int workStart, int workEnd
});




}
/// @nodoc
class __$ParticipantCopyWithImpl<$Res>
    implements _$ParticipantCopyWith<$Res> {
  __$ParticipantCopyWithImpl(this._self, this._then);

  final _Participant _self;
  final $Res Function(_Participant) _then;

/// Create a copy of Participant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? timezoneName = null,Object? workStart = null,Object? workEnd = null,}) {
  return _then(_Participant(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,timezoneName: null == timezoneName ? _self.timezoneName : timezoneName // ignore: cast_nullable_to_non_nullable
as String,workStart: null == workStart ? _self.workStart : workStart // ignore: cast_nullable_to_non_nullable
as int,workEnd: null == workEnd ? _self.workEnd : workEnd // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
