// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorite_city.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FavoriteCity {

 String get cityName; String get countryName; String get timezoneName; double get latitude; double get longitude; bool get isPinned;
/// Create a copy of FavoriteCity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteCityCopyWith<FavoriteCity> get copyWith => _$FavoriteCityCopyWithImpl<FavoriteCity>(this as FavoriteCity, _$identity);

  /// Serializes this FavoriteCity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteCity&&(identical(other.cityName, cityName) || other.cityName == cityName)&&(identical(other.countryName, countryName) || other.countryName == countryName)&&(identical(other.timezoneName, timezoneName) || other.timezoneName == timezoneName)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.isPinned, isPinned) || other.isPinned == isPinned));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cityName,countryName,timezoneName,latitude,longitude,isPinned);

@override
String toString() {
  return 'FavoriteCity(cityName: $cityName, countryName: $countryName, timezoneName: $timezoneName, latitude: $latitude, longitude: $longitude, isPinned: $isPinned)';
}


}

/// @nodoc
abstract mixin class $FavoriteCityCopyWith<$Res>  {
  factory $FavoriteCityCopyWith(FavoriteCity value, $Res Function(FavoriteCity) _then) = _$FavoriteCityCopyWithImpl;
@useResult
$Res call({
 String cityName, String countryName, String timezoneName, double latitude, double longitude, bool isPinned
});




}
/// @nodoc
class _$FavoriteCityCopyWithImpl<$Res>
    implements $FavoriteCityCopyWith<$Res> {
  _$FavoriteCityCopyWithImpl(this._self, this._then);

  final FavoriteCity _self;
  final $Res Function(FavoriteCity) _then;

/// Create a copy of FavoriteCity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cityName = null,Object? countryName = null,Object? timezoneName = null,Object? latitude = null,Object? longitude = null,Object? isPinned = null,}) {
  return _then(_self.copyWith(
cityName: null == cityName ? _self.cityName : cityName // ignore: cast_nullable_to_non_nullable
as String,countryName: null == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String,timezoneName: null == timezoneName ? _self.timezoneName : timezoneName // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,isPinned: null == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FavoriteCity].
extension FavoriteCityPatterns on FavoriteCity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavoriteCity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavoriteCity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavoriteCity value)  $default,){
final _that = this;
switch (_that) {
case _FavoriteCity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavoriteCity value)?  $default,){
final _that = this;
switch (_that) {
case _FavoriteCity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String cityName,  String countryName,  String timezoneName,  double latitude,  double longitude,  bool isPinned)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavoriteCity() when $default != null:
return $default(_that.cityName,_that.countryName,_that.timezoneName,_that.latitude,_that.longitude,_that.isPinned);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String cityName,  String countryName,  String timezoneName,  double latitude,  double longitude,  bool isPinned)  $default,) {final _that = this;
switch (_that) {
case _FavoriteCity():
return $default(_that.cityName,_that.countryName,_that.timezoneName,_that.latitude,_that.longitude,_that.isPinned);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String cityName,  String countryName,  String timezoneName,  double latitude,  double longitude,  bool isPinned)?  $default,) {final _that = this;
switch (_that) {
case _FavoriteCity() when $default != null:
return $default(_that.cityName,_that.countryName,_that.timezoneName,_that.latitude,_that.longitude,_that.isPinned);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FavoriteCity implements FavoriteCity {
  const _FavoriteCity({required this.cityName, required this.countryName, required this.timezoneName, required this.latitude, required this.longitude, this.isPinned = false});
  factory _FavoriteCity.fromJson(Map<String, dynamic> json) => _$FavoriteCityFromJson(json);

@override final  String cityName;
@override final  String countryName;
@override final  String timezoneName;
@override final  double latitude;
@override final  double longitude;
@override@JsonKey() final  bool isPinned;

/// Create a copy of FavoriteCity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteCityCopyWith<_FavoriteCity> get copyWith => __$FavoriteCityCopyWithImpl<_FavoriteCity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavoriteCityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteCity&&(identical(other.cityName, cityName) || other.cityName == cityName)&&(identical(other.countryName, countryName) || other.countryName == countryName)&&(identical(other.timezoneName, timezoneName) || other.timezoneName == timezoneName)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.isPinned, isPinned) || other.isPinned == isPinned));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cityName,countryName,timezoneName,latitude,longitude,isPinned);

@override
String toString() {
  return 'FavoriteCity(cityName: $cityName, countryName: $countryName, timezoneName: $timezoneName, latitude: $latitude, longitude: $longitude, isPinned: $isPinned)';
}


}

/// @nodoc
abstract mixin class _$FavoriteCityCopyWith<$Res> implements $FavoriteCityCopyWith<$Res> {
  factory _$FavoriteCityCopyWith(_FavoriteCity value, $Res Function(_FavoriteCity) _then) = __$FavoriteCityCopyWithImpl;
@override @useResult
$Res call({
 String cityName, String countryName, String timezoneName, double latitude, double longitude, bool isPinned
});




}
/// @nodoc
class __$FavoriteCityCopyWithImpl<$Res>
    implements _$FavoriteCityCopyWith<$Res> {
  __$FavoriteCityCopyWithImpl(this._self, this._then);

  final _FavoriteCity _self;
  final $Res Function(_FavoriteCity) _then;

/// Create a copy of FavoriteCity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cityName = null,Object? countryName = null,Object? timezoneName = null,Object? latitude = null,Object? longitude = null,Object? isPinned = null,}) {
  return _then(_FavoriteCity(
cityName: null == cityName ? _self.cityName : cityName // ignore: cast_nullable_to_non_nullable
as String,countryName: null == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String,timezoneName: null == timezoneName ? _self.timezoneName : timezoneName // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,isPinned: null == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
