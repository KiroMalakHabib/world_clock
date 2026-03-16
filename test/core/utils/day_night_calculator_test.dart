import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:world_clock/core/utils/day_night_calculator.dart';

void main() {
  setUpAll(() {
    tz.initializeTimeZones();
  });

  group('isDaytime', () {
    group('standard latitudes', () {
      test('noon at equator on equinox is daytime', () {
        final location = tz.getLocation('Africa/Nairobi');
        // March 20 near equinox, noon local time
        final dateTime = tz.TZDateTime(location, 2025, 3, 20, 12, 0, 0);

        final result = isDaytime(
          dateTime: dateTime,
          latitude: 0.0, // equator
          longitude: 36.8, // Nairobi
        );

        expect(result, isTrue);
      });

      test('midnight at equator is nighttime', () {
        final location = tz.getLocation('Africa/Nairobi');
        final dateTime = tz.TZDateTime(location, 2025, 3, 20, 0, 0, 0);

        final result = isDaytime(
          dateTime: dateTime,
          latitude: 0.0,
          longitude: 36.8,
        );

        expect(result, isFalse);
      });

      test('noon in New York in summer is daytime', () {
        final location = tz.getLocation('America/New_York');
        // June 21 summer solstice, noon
        final dateTime = tz.TZDateTime(location, 2025, 6, 21, 12, 0, 0);

        final result = isDaytime(
          dateTime: dateTime,
          latitude: 40.7128,
          longitude: -74.0060,
        );

        expect(result, isTrue);
      });

      test('midnight in New York is nighttime', () {
        final location = tz.getLocation('America/New_York');
        final dateTime = tz.TZDateTime(location, 2025, 6, 21, 0, 0, 0);

        final result = isDaytime(
          dateTime: dateTime,
          latitude: 40.7128,
          longitude: -74.0060,
        );

        expect(result, isFalse);
      });

      test('early morning before sunrise is nighttime', () {
        final location = tz.getLocation('America/New_York');
        // 3 AM - well before sunrise
        final dateTime = tz.TZDateTime(location, 2025, 3, 20, 3, 0, 0);

        final result = isDaytime(
          dateTime: dateTime,
          latitude: 40.7128,
          longitude: -74.0060,
        );

        expect(result, isFalse);
      });

      test('late evening after sunset is nighttime', () {
        final location = tz.getLocation('America/New_York');
        // 11 PM - well after sunset
        final dateTime = tz.TZDateTime(location, 2025, 3, 20, 23, 0, 0);

        final result = isDaytime(
          dateTime: dateTime,
          latitude: 40.7128,
          longitude: -74.0060,
        );

        expect(result, isFalse);
      });
    });

    group('polar regions', () {
      test('midnight sun - Arctic in summer returns true', () {
        // June 21 at very high latitude - midnight sun
        final dateTime = tz.TZDateTime.utc(2025, 6, 21, 0, 0, 0);

        final result = isDaytime(
          dateTime: dateTime,
          latitude: 78.0, // Svalbard
          longitude: 16.0,
        );

        // During midnight sun, should be daytime even at midnight
        expect(result, isTrue);
      });

      test('polar night - Arctic in winter returns false', () {
        // December 21 at very high latitude - polar night
        final dateTime = tz.TZDateTime.utc(2025, 12, 21, 12, 0, 0);

        final result = isDaytime(
          dateTime: dateTime,
          latitude: 78.0, // Svalbard
          longitude: 16.0,
        );

        // During polar night, should be nighttime even at noon
        expect(result, isFalse);
      });
    });

    group('equator', () {
      test('sunrise time at equator is roughly 6 AM year-round', () {
        final location = tz.getLocation('Africa/Nairobi');
        // 7 AM should be daytime at equator any time of year
        final dateTime = tz.TZDateTime(location, 2025, 6, 21, 7, 0, 0);

        final result = isDaytime(
          dateTime: dateTime,
          latitude: 0.0,
          longitude: 36.8,
        );

        expect(result, isTrue);
      });

      test('5 AM at equator is nighttime', () {
        final location = tz.getLocation('Africa/Nairobi');
        final dateTime = tz.TZDateTime(location, 2025, 6, 21, 5, 0, 0);

        final result = isDaytime(
          dateTime: dateTime,
          latitude: 0.0,
          longitude: 36.8,
        );

        expect(result, isFalse);
      });

      test('sunset at equator is roughly 6 PM year-round', () {
        final location = tz.getLocation('Africa/Nairobi');
        // 5:30 PM should still be daytime at equator
        final dateTime = tz.TZDateTime(location, 2025, 12, 21, 17, 30, 0);

        final result = isDaytime(
          dateTime: dateTime,
          latitude: 0.0,
          longitude: 36.8,
        );

        expect(result, isTrue);
      });
    });
  });
}
