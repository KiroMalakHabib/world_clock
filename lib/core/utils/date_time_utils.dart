import 'package:intl/intl.dart';
import 'package:timezone/timezone.dart' as tz;

String formatTime(tz.TZDateTime dateTime, {required bool use24h}) {
  final pattern = use24h ? 'HH:mm:ss' : 'hh:mm:ss a';
  return DateFormat(pattern).format(dateTime);
}

String formatTimeShort(tz.TZDateTime dateTime, {required bool use24h}) {
  final pattern = use24h ? 'HH:mm' : 'hh:mm a';
  return DateFormat(pattern).format(dateTime);
}

String formatDate(tz.TZDateTime dateTime) {
  return DateFormat('EEE, MMM d').format(dateTime);
}

String getOffsetString(Duration offset) {
  final hours = offset.inHours;
  final minutes = offset.inMinutes.remainder(60).abs();
  final sign = hours >= 0 ? '+' : '';
  if (minutes == 0) return 'UTC$sign$hours';
  return 'UTC$sign$hours:${minutes.toString().padLeft(2, '0')}';
}

String getRelativeOffset(Duration localOffset, Duration targetOffset) {
  final diff = targetOffset - localOffset;
  final hours = diff.inHours;
  final minutes = diff.inMinutes.remainder(60).abs();
  if (hours == 0 && minutes == 0) return '';
  final absHours = hours.abs();
  final suffix = minutes > 0 ? ':${minutes.toString().padLeft(2, '0')}' : '';
  if (hours > 0 || (hours == 0 && diff.inMinutes > 0)) {
    return '+$absHours$suffix';
  }
  return '-$absHours$suffix';
}
