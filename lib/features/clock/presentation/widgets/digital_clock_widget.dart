import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:world_clock/core/providers/clock_format_provider.dart';
import 'package:world_clock/core/utils/date_time_utils.dart';

class DigitalClockWidget extends ConsumerWidget {
  const DigitalClockWidget({
    required this.dateTime,
    this.style,
    super.key,
  });

  final DateTime dateTime;
  final TextStyle? style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final use24h = ref.watch(clockFormatProvider);
    final tzDateTime = dateTime is tz.TZDateTime
        ? dateTime as tz.TZDateTime
        : tz.TZDateTime.from(dateTime, tz.local);

    return Text(
      formatTime(tzDateTime, use24h: use24h),
      style: style ??
          Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontFeatures: [
                  const FontFeature.tabularFigures(),
                ],
                fontWeight: FontWeight.w600,
              ),
    );
  }
}
