import 'package:timezone/timezone.dart' as tz;
import 'package:world_clock/core/error/exceptions.dart';

class TimezoneLocalDatasource {
  tz.TZDateTime getCurrentTime(String timezoneName) {
    try {
      final location = tz.getLocation(timezoneName);
      return tz.TZDateTime.now(location);
    } on tz.LocationNotFoundException {
      throw TimezoneException('Unknown timezone: $timezoneName');
    }
  }

  tz.TZDateTime convertTime(
    DateTime dateTime,
    String fromTimezone,
    String toTimezone,
  ) {
    try {
      final fromLocation = tz.getLocation(fromTimezone);
      final toLocation = tz.getLocation(toTimezone);
      final fromTime = tz.TZDateTime.from(dateTime, fromLocation);
      return tz.TZDateTime.from(fromTime.toUtc(), toLocation);
    } on tz.LocationNotFoundException catch (e) {
      throw TimezoneException('Unknown timezone: $e');
    }
  }

  Duration getUtcOffset(String timezoneName) {
    final time = getCurrentTime(timezoneName);
    return time.timeZoneOffset;
  }

  String getAbbreviation(String timezoneName) {
    final time = getCurrentTime(timezoneName);
    return time.timeZoneName;
  }
}
