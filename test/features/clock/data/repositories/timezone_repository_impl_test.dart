import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:world_clock/core/error/exceptions.dart';
import 'package:world_clock/core/error/failures.dart';
import 'package:world_clock/features/clock/data/datasources/timezone_local_datasource.dart';
import 'package:world_clock/features/clock/data/repositories/timezone_repository_impl.dart';

class MockTimezoneLocalDatasource extends Mock
    implements TimezoneLocalDatasource {}

void main() {
  late TimezoneRepositoryImpl repository;
  late MockTimezoneLocalDatasource mockDatasource;

  setUpAll(() {
    tz.initializeTimeZones();
  });

  setUp(() {
    mockDatasource = MockTimezoneLocalDatasource();
    repository = TimezoneRepositoryImpl(mockDatasource);
  });

  group('getWorldClock', () {
    const cityName = 'New York';
    const countryName = 'United States';
    const timezoneName = 'America/New_York';
    const latitude = 40.7128;
    const longitude = -74.0060;

    test('returns Right with WorldClock on success', () {
      final location = tz.getLocation(timezoneName);
      final currentTime = tz.TZDateTime(location, 2025, 6, 15, 12, 0, 0);
      const abbreviation = 'EDT';
      const utcOffset = Duration(hours: -4);

      when(() => mockDatasource.getCurrentTime(timezoneName))
          .thenReturn(currentTime);
      when(() => mockDatasource.getAbbreviation(timezoneName))
          .thenReturn(abbreviation);
      when(() => mockDatasource.getUtcOffset(timezoneName))
          .thenReturn(utcOffset);

      final result = repository.getWorldClock(
        cityName: cityName,
        countryName: countryName,
        timezoneName: timezoneName,
        latitude: latitude,
        longitude: longitude,
      );

      expect(result, isA<Right>());
      result.fold(
        (failure) => fail('Expected Right but got Left: $failure'),
        (worldClock) {
          expect(worldClock.cityName, cityName);
          expect(worldClock.countryName, countryName);
          expect(worldClock.timezoneName, timezoneName);
          expect(worldClock.currentTime, currentTime);
          expect(worldClock.abbreviation, abbreviation);
          expect(worldClock.utcOffset, utcOffset);
          expect(worldClock.id, '${cityName}_$timezoneName');
        },
      );

      verify(() => mockDatasource.getCurrentTime(timezoneName)).called(1);
      verify(() => mockDatasource.getAbbreviation(timezoneName)).called(1);
      verify(() => mockDatasource.getUtcOffset(timezoneName)).called(1);
    });

    test('returns Left with TimezoneFailure when datasource throws', () {
      when(() => mockDatasource.getCurrentTime(timezoneName))
          .thenThrow(const TimezoneException('Unknown timezone: Invalid/Zone'));

      final result = repository.getWorldClock(
        cityName: cityName,
        countryName: countryName,
        timezoneName: timezoneName,
        latitude: latitude,
        longitude: longitude,
      );

      expect(result, isA<Left>());
      result.fold(
        (failure) {
          expect(failure, isA<TimezoneFailure>());
          expect(
            (failure as TimezoneFailure).message,
            'Unknown timezone: Invalid/Zone',
          );
        },
        (worldClock) => fail('Expected Left but got Right: $worldClock'),
      );
    });

    test(
        'returns Left when getAbbreviation throws TimezoneException',
        () {
      final location = tz.getLocation(timezoneName);
      final currentTime = tz.TZDateTime(location, 2025, 6, 15, 12, 0, 0);

      when(() => mockDatasource.getCurrentTime(timezoneName))
          .thenReturn(currentTime);
      when(() => mockDatasource.getAbbreviation(timezoneName))
          .thenThrow(const TimezoneException('Abbreviation error'));

      final result = repository.getWorldClock(
        cityName: cityName,
        countryName: countryName,
        timezoneName: timezoneName,
        latitude: latitude,
        longitude: longitude,
      );

      expect(result, isA<Left>());
      result.fold(
        (failure) {
          expect(failure, isA<TimezoneFailure>());
        },
        (_) => fail('Expected Left'),
      );
    });
  });

  group('convertTime', () {
    test('returns Right with converted DateTime on success', () {
      final inputDateTime = DateTime(2025, 6, 15, 12, 0, 0);
      const fromTimezone = 'America/New_York';
      const toTimezone = 'Europe/London';
      final toLocation = tz.getLocation(toTimezone);
      final convertedTime = tz.TZDateTime(toLocation, 2025, 6, 15, 17, 0, 0);

      when(
        () => mockDatasource.convertTime(inputDateTime, fromTimezone, toTimezone),
      ).thenReturn(convertedTime);

      final result = repository.convertTime(
        dateTime: inputDateTime,
        fromTimezone: fromTimezone,
        toTimezone: toTimezone,
      );

      expect(result, isA<Right>());
      result.fold(
        (failure) => fail('Expected Right but got Left: $failure'),
        (dateTime) {
          expect(dateTime, convertedTime);
        },
      );
    });

    test('returns Left with TimezoneFailure when conversion throws', () {
      final inputDateTime = DateTime(2025, 6, 15, 12, 0, 0);
      const fromTimezone = 'Invalid/Zone';
      const toTimezone = 'Europe/London';

      when(
        () => mockDatasource.convertTime(inputDateTime, fromTimezone, toTimezone),
      ).thenThrow(const TimezoneException('Unknown timezone: Invalid/Zone'));

      final result = repository.convertTime(
        dateTime: inputDateTime,
        fromTimezone: fromTimezone,
        toTimezone: toTimezone,
      );

      expect(result, isA<Left>());
      result.fold(
        (failure) {
          expect(failure, isA<TimezoneFailure>());
        },
        (_) => fail('Expected Left'),
      );
    });
  });
}
