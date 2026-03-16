import 'package:fpdart/fpdart.dart';
import 'package:world_clock/core/error/exceptions.dart';
import 'package:world_clock/core/error/failures.dart';
import 'package:world_clock/core/utils/day_night_calculator.dart';
import 'package:world_clock/features/clock/data/datasources/timezone_local_datasource.dart';
import 'package:world_clock/features/clock/domain/entities/world_clock.dart';
import 'package:world_clock/features/clock/domain/repositories/timezone_repository.dart';

class TimezoneRepositoryImpl implements TimezoneRepository {
  TimezoneRepositoryImpl(this._datasource);

  final TimezoneLocalDatasource _datasource;

  @override
  Either<Failure, WorldClock> getWorldClock({
    required String cityName,
    required String countryName,
    required String timezoneName,
    required double latitude,
    required double longitude,
  }) {
    try {
      final currentTime = _datasource.getCurrentTime(timezoneName);
      final abbreviation = _datasource.getAbbreviation(timezoneName);
      final utcOffset = _datasource.getUtcOffset(timezoneName);

      return Right(
        WorldClock(
          id: '${cityName}_$timezoneName',
          cityName: cityName,
          countryName: countryName,
          timezoneName: timezoneName,
          utcOffset: utcOffset,
          currentTime: currentTime,
          isDaytime: isDaytime(
            dateTime: currentTime,
            latitude: latitude,
            longitude: longitude,
          ),
          abbreviation: abbreviation,
        ),
      );
    } on TimezoneException catch (e) {
      return Left(Failure.timezone(message: e.message));
    }
  }

  @override
  Either<Failure, DateTime> convertTime({
    required DateTime dateTime,
    required String fromTimezone,
    required String toTimezone,
  }) {
    try {
      final result = _datasource.convertTime(
        dateTime,
        fromTimezone,
        toTimezone,
      );
      return Right(result);
    } on TimezoneException catch (e) {
      return Left(Failure.timezone(message: e.message));
    }
  }
}
