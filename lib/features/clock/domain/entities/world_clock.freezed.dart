// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'world_clock.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorldClock {

 String get id; String get cityName; String get countryName; String get timezoneName; Duration get utcOffset; DateTime get currentTime; bool get isDaytime; String get abbreviation;
/// Create a copy of WorldClock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorldClockCopyWith<WorldClock> get copyWith => _$WorldClockCopyWithImpl<WorldClock>(this as WorldClock, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorldClock&&(identical(other.id, id) || other.id == id)&&(identical(other.cityName, cityName) || other.cityName == cityName)&&(identical(other.countryName, countryName) || other.countryName == countryName)&&(identical(other.timezoneName, timezoneName) || other.timezoneName == timezoneName)&&(identical(other.utcOffset, utcOffset) || other.utcOffset == utcOffset)&&(identical(other.currentTime, currentTime) || other.currentTime == currentTime)&&(identical(other.isDaytime, isDaytime) || other.isDaytime == isDaytime)&&(identical(other.abbreviation, abbreviation) || other.abbreviation == abbreviation));
}


@override
int get hashCode => Object.hash(runtimeType,id,cityName,countryName,timezoneName,utcOffset,currentTime,isDaytime,abbreviation);

@override
String toString() {
  return 'WorldClock(id: $id, cityName: $cityName, countryName: $countryName, timezoneName: $timezoneName, utcOffset: $utcOffset, currentTime: $currentTime, isDaytime: $isDaytime, abbreviation: $abbreviation)';
}


}

/// @nodoc
abstract mixin class $WorldClockCopyWith<$Res>  {
  factory $WorldClockCopyWith(WorldClock value, $Res Function(WorldClock) _then) = _$WorldClockCopyWithImpl;
@useResult
$Res call({
 String id, String cityName, String countryName, String timezoneName, Duration utcOffset, DateTime currentTime, bool isDaytime, String abbreviation
});




}
/// @nodoc
class _$WorldClockCopyWithImpl<$Res>
    implements $WorldClockCopyWith<$Res> {
  _$WorldClockCopyWithImpl(this._self, this._then);

  final WorldClock _self;
  final $Res Function(WorldClock) _then;

/// Create a copy of WorldClock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? cityName = null,Object? countryName = null,Object? timezoneName = null,Object? utcOffset = null,Object? currentTime = null,Object? isDaytime = null,Object? abbreviation = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,cityName: null == cityName ? _self.cityName : cityName // ignore: cast_nullable_to_non_nullable
as String,countryName: null == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String,timezoneName: null == timezoneName ? _self.timezoneName : timezoneName // ignore: cast_nullable_to_non_nullable
as String,utcOffset: null == utcOffset ? _self.utcOffset : utcOffset // ignore: cast_nullable_to_non_nullable
as Duration,currentTime: null == currentTime ? _self.currentTime : currentTime // ignore: cast_nullable_to_non_nullable
as DateTime,isDaytime: null == isDaytime ? _self.isDaytime : isDaytime // ignore: cast_nullable_to_non_nullable
as bool,abbreviation: null == abbreviation ? _self.abbreviation : abbreviation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WorldClock].
extension WorldClockPatterns on WorldClock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorldClock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorldClock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorldClock value)  $default,){
final _that = this;
switch (_that) {
case _WorldClock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorldClock value)?  $default,){
final _that = this;
switch (_that) {
case _WorldClock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String cityName,  String countryName,  String timezoneName,  Duration utcOffset,  DateTime currentTime,  bool isDaytime,  String abbreviation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorldClock() when $default != null:
return $default(_that.id,_that.cityName,_that.countryName,_that.timezoneName,_that.utcOffset,_that.currentTime,_that.isDaytime,_that.abbreviation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String cityName,  String countryName,  String timezoneName,  Duration utcOffset,  DateTime currentTime,  bool isDaytime,  String abbreviation)  $default,) {final _that = this;
switch (_that) {
case _WorldClock():
return $default(_that.id,_that.cityName,_that.countryName,_that.timezoneName,_that.utcOffset,_that.currentTime,_that.isDaytime,_that.abbreviation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String cityName,  String countryName,  String timezoneName,  Duration utcOffset,  DateTime currentTime,  bool isDaytime,  String abbreviation)?  $default,) {final _that = this;
switch (_that) {
case _WorldClock() when $default != null:
return $default(_that.id,_that.cityName,_that.countryName,_that.timezoneName,_that.utcOffset,_that.currentTime,_that.isDaytime,_that.abbreviation);case _:
  return null;

}
}

}

/// @nodoc


class _WorldClock implements WorldClock {
  const _WorldClock({required this.id, required this.cityName, required this.countryName, required this.timezoneName, required this.utcOffset, required this.currentTime, required this.isDaytime, required this.abbreviation});
  

@override final  String id;
@override final  String cityName;
@override final  String countryName;
@override final  String timezoneName;
@override final  Duration utcOffset;
@override final  DateTime currentTime;
@override final  bool isDaytime;
@override final  String abbreviation;

/// Create a copy of WorldClock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorldClockCopyWith<_WorldClock> get copyWith => __$WorldClockCopyWithImpl<_WorldClock>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorldClock&&(identical(other.id, id) || other.id == id)&&(identical(other.cityName, cityName) || other.cityName == cityName)&&(identical(other.countryName, countryName) || other.countryName == countryName)&&(identical(other.timezoneName, timezoneName) || other.timezoneName == timezoneName)&&(identical(other.utcOffset, utcOffset) || other.utcOffset == utcOffset)&&(identical(other.currentTime, currentTime) || other.currentTime == currentTime)&&(identical(other.isDaytime, isDaytime) || other.isDaytime == isDaytime)&&(identical(other.abbreviation, abbreviation) || other.abbreviation == abbreviation));
}


@override
int get hashCode => Object.hash(runtimeType,id,cityName,countryName,timezoneName,utcOffset,currentTime,isDaytime,abbreviation);

@override
String toString() {
  return 'WorldClock(id: $id, cityName: $cityName, countryName: $countryName, timezoneName: $timezoneName, utcOffset: $utcOffset, currentTime: $currentTime, isDaytime: $isDaytime, abbreviation: $abbreviation)';
}


}

/// @nodoc
abstract mixin class _$WorldClockCopyWith<$Res> implements $WorldClockCopyWith<$Res> {
  factory _$WorldClockCopyWith(_WorldClock value, $Res Function(_WorldClock) _then) = __$WorldClockCopyWithImpl;
@override @useResult
$Res call({
 String id, String cityName, String countryName, String timezoneName, Duration utcOffset, DateTime currentTime, bool isDaytime, String abbreviation
});




}
/// @nodoc
class __$WorldClockCopyWithImpl<$Res>
    implements _$WorldClockCopyWith<$Res> {
  __$WorldClockCopyWithImpl(this._self, this._then);

  final _WorldClock _self;
  final $Res Function(_WorldClock) _then;

/// Create a copy of WorldClock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? cityName = null,Object? countryName = null,Object? timezoneName = null,Object? utcOffset = null,Object? currentTime = null,Object? isDaytime = null,Object? abbreviation = null,}) {
  return _then(_WorldClock(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,cityName: null == cityName ? _self.cityName : cityName // ignore: cast_nullable_to_non_nullable
as String,countryName: null == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String,timezoneName: null == timezoneName ? _self.timezoneName : timezoneName // ignore: cast_nullable_to_non_nullable
as String,utcOffset: null == utcOffset ? _self.utcOffset : utcOffset // ignore: cast_nullable_to_non_nullable
as Duration,currentTime: null == currentTime ? _self.currentTime : currentTime // ignore: cast_nullable_to_non_nullable
as DateTime,isDaytime: null == isDaytime ? _self.isDaytime : isDaytime // ignore: cast_nullable_to_non_nullable
as bool,abbreviation: null == abbreviation ? _self.abbreviation : abbreviation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
