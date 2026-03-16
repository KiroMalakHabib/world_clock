import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:world_clock/core/utils/date_time_utils.dart';

void main() {
  setUpAll(() {
    tz.initializeTimeZones();
  });

  group('formatTime', () {
    test('formats time in 24h format with seconds', () {
      final location = tz.getLocation('Etc/UTC');
      final dateTime = tz.TZDateTime(location, 2025, 1, 15, 14, 30, 45);

      final result = formatTime(dateTime, use24h: true);

      expect(result, '14:30:45');
    });

    test('formats time in 12h format with seconds and AM/PM', () {
      final location = tz.getLocation('Etc/UTC');
      final dateTime = tz.TZDateTime(location, 2025, 1, 15, 14, 30, 45);

      final result = formatTime(dateTime, use24h: false);

      expect(result, '02:30:45 PM');
    });

    test('formats midnight in 24h format', () {
      final location = tz.getLocation('Etc/UTC');
      final dateTime = tz.TZDateTime(location, 2025, 1, 15, 0, 0, 0);

      final result = formatTime(dateTime, use24h: true);

      expect(result, '00:00:00');
    });

    test('formats midnight in 12h format', () {
      final location = tz.getLocation('Etc/UTC');
      final dateTime = tz.TZDateTime(location, 2025, 1, 15, 0, 0, 0);

      final result = formatTime(dateTime, use24h: false);

      expect(result, '12:00:00 AM');
    });

    test('formats noon in 12h format', () {
      final location = tz.getLocation('Etc/UTC');
      final dateTime = tz.TZDateTime(location, 2025, 1, 15, 12, 0, 0);

      final result = formatTime(dateTime, use24h: false);

      expect(result, '12:00:00 PM');
    });
  });

  group('formatTimeShort', () {
    test('formats time in 24h short format without seconds', () {
      final location = tz.getLocation('Etc/UTC');
      final dateTime = tz.TZDateTime(location, 2025, 1, 15, 14, 30, 45);

      final result = formatTimeShort(dateTime, use24h: true);

      expect(result, '14:30');
    });

    test('formats time in 12h short format without seconds', () {
      final location = tz.getLocation('Etc/UTC');
      final dateTime = tz.TZDateTime(location, 2025, 1, 15, 14, 30, 45);

      final result = formatTimeShort(dateTime, use24h: false);

      expect(result, '02:30 PM');
    });

    test('formats morning time in 12h short format', () {
      final location = tz.getLocation('Etc/UTC');
      final dateTime = tz.TZDateTime(location, 2025, 1, 15, 9, 5, 0);

      final result = formatTimeShort(dateTime, use24h: false);

      expect(result, '09:05 AM');
    });
  });

  group('getOffsetString', () {
    test('returns positive whole hour offset', () {
      final result = getOffsetString(const Duration(hours: 5));

      expect(result, 'UTC+5');
    });

    test('returns negative whole hour offset', () {
      final result = getOffsetString(const Duration(hours: -5));

      expect(result, 'UTC-5');
    });

    test('returns zero offset', () {
      final result = getOffsetString(Duration.zero);

      expect(result, 'UTC+0');
    });

    test('returns offset with minutes', () {
      final result = getOffsetString(
        const Duration(hours: 5, minutes: 30),
      );

      expect(result, 'UTC+5:30');
    });

    test('returns negative offset with minutes', () {
      final result = getOffsetString(
        const Duration(hours: -9, minutes: -30),
      );

      expect(result, 'UTC-9:30');
    });

    test('returns offset with 45 minutes', () {
      final result = getOffsetString(
        const Duration(hours: 5, minutes: 45),
      );

      expect(result, 'UTC+5:45');
    });
  });

  group('getRelativeOffset', () {
    test('returns empty string for same offset', () {
      const local = Duration(hours: 5);
      const target = Duration(hours: 5);

      final result = getRelativeOffset(local, target);

      expect(result, '');
    });

    test('returns positive difference when target is ahead', () {
      const local = Duration(hours: 0);
      const target = Duration(hours: 3);

      final result = getRelativeOffset(local, target);

      expect(result, '+3');
    });

    test('returns negative difference when target is behind', () {
      const local = Duration(hours: 5);
      const target = Duration(hours: 2);

      final result = getRelativeOffset(local, target);

      expect(result, '-3');
    });

    test('returns difference with minutes', () {
      const local = Duration(hours: 0);
      const target = Duration(hours: 5, minutes: 30);

      final result = getRelativeOffset(local, target);

      expect(result, '+5:30');
    });

    test('returns negative difference with minutes', () {
      const local = Duration(hours: 5, minutes: 30);
      const target = Duration(hours: 0);

      final result = getRelativeOffset(local, target);

      expect(result, '-5:30');
    });

    test('handles large positive differences', () {
      const local = Duration(hours: -5);
      const target = Duration(hours: 9);

      final result = getRelativeOffset(local, target);

      expect(result, '+14');
    });
  });
}
