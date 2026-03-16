import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:timezone/timezone.dart' as tz;

part 'converter_providers.g.dart';

@riverpod
class FromTimezone extends _$FromTimezone {
  @override
  String? build() => null;

  // Riverpod notifier methods use void return.
  // ignore: use_setters_to_change_properties
  void update(String timezone) => state = timezone;
}

@riverpod
class ToTimezone extends _$ToTimezone {
  @override
  String? build() => null;

  // Riverpod notifier methods use void return.
  // ignore: use_setters_to_change_properties
  void update(String timezone) => state = timezone;
}

@riverpod
class SelectedTime extends _$SelectedTime {
  @override
  DateTime build() => DateTime.now();

  // Riverpod notifier methods use void return.
  // ignore: use_setters_to_change_properties
  void update(DateTime time) => state = time;
}

@riverpod
DateTime? convertedTime(Ref ref) {
  final from = ref.watch(fromTimezoneProvider);
  final to = ref.watch(toTimezoneProvider);
  final time = ref.watch(selectedTimeProvider);

  if (from == null || to == null) return null;

  try {
    final fromLocation = tz.getLocation(from);
    final toLocation = tz.getLocation(to);
    final fromTime = tz.TZDateTime(
      fromLocation,
      time.year,
      time.month,
      time.day,
      time.hour,
      time.minute,
    );
    return tz.TZDateTime.from(fromTime.toUtc(), toLocation);
  } on Exception {
    return null;
  }
}
