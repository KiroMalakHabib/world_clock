import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorite_city.freezed.dart';
part 'favorite_city.g.dart';

@freezed
abstract class FavoriteCity with _$FavoriteCity {
  const factory FavoriteCity({
    required String cityName,
    required String countryName,
    required String timezoneName,
    required double latitude,
    required double longitude,
    @Default(false) bool isPinned,
  }) = _FavoriteCity;

  factory FavoriteCity.fromJson(Map<String, dynamic> json) =>
      _$FavoriteCityFromJson(json);
}
