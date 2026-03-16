import 'package:freezed_annotation/freezed_annotation.dart';

part 'world_clock.freezed.dart';

@freezed
abstract class WorldClock with _$WorldClock {
  const factory WorldClock({
    required String id,
    required String cityName,
    required String countryName,
    required String timezoneName,
    required Duration utcOffset,
    required DateTime currentTime,
    required bool isDaytime,
    required String abbreviation,
  }) = _WorldClock;
}
