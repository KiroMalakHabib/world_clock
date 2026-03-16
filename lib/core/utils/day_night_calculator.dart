import 'dart:math' as math;

import 'package:timezone/timezone.dart' as tz;

bool isDaytime({
  required tz.TZDateTime dateTime,
  required double latitude,
  required double longitude,
}) {
  final dayOfYear = _dayOfYear(dateTime);
  final solarDeclination = _solarDeclination(dayOfYear);
  final latRad = latitude * math.pi / 180;

  final cosHourAngle = -math.tan(latRad) * math.tan(solarDeclination);

  // Handle polar day/night
  if (cosHourAngle < -1) return true; // Midnight sun
  if (cosHourAngle > 1) return false; // Polar night

  final hourAngle = math.acos(cosHourAngle);
  final sunriseHour = 12 - (hourAngle * 180 / math.pi) / 15;
  final sunsetHour = 12 + (hourAngle * 180 / math.pi) / 15;

  final currentHour =
      dateTime.hour + dateTime.minute / 60 + dateTime.second / 3600;

  return currentHour >= sunriseHour && currentHour <= sunsetHour;
}

int _dayOfYear(DateTime date) {
  return date.difference(DateTime(date.year)).inDays + 1;
}

double _solarDeclination(int dayOfYear) {
  return -23.45 *
      math.pi /
      180 *
      math.cos(2 * math.pi / 365 * (dayOfYear + 10));
}
