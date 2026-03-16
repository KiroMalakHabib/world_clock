import 'package:fpdart/fpdart.dart';
import 'package:world_clock/core/error/failures.dart';
import 'package:world_clock/features/clock/domain/entities/world_clock.dart';

abstract class TimezoneRepository {
  Either<Failure, WorldClock> getWorldClock({
    required String cityName,
    required String countryName,
    required String timezoneName,
    required double latitude,
    required double longitude,
  });

  Either<Failure, DateTime> convertTime({
    required DateTime dateTime,
    required String fromTimezone,
    required String toTimezone,
  });
}
