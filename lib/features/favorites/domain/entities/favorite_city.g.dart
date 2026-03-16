// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_city.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FavoriteCity _$FavoriteCityFromJson(Map<String, dynamic> json) =>
    _FavoriteCity(
      cityName: json['cityName'] as String,
      countryName: json['countryName'] as String,
      timezoneName: json['timezoneName'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      isPinned: json['isPinned'] as bool? ?? false,
    );

Map<String, dynamic> _$FavoriteCityToJson(_FavoriteCity instance) =>
    <String, dynamic>{
      'cityName': instance.cityName,
      'countryName': instance.countryName,
      'timezoneName': instance.timezoneName,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'isPinned': instance.isPinned,
    };
