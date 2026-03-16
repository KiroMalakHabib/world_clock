import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:world_clock/core/extensions/context_extensions.dart';
import 'package:world_clock/core/utils/date_time_utils.dart';
import 'package:world_clock/features/clock/domain/entities/world_clock.dart';
import 'package:world_clock/features/clock/presentation/providers/clock_providers.dart';
import 'package:world_clock/features/clock/presentation/widgets/analog_clock_widget.dart';
import 'package:world_clock/features/clock/presentation/widgets/day_night_indicator.dart';
import 'package:world_clock/features/clock/presentation/widgets/digital_clock_widget.dart';

class ClockCard extends ConsumerWidget {
  const ClockCard({required this.clock, super.key});

  final WorldClock clock;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAnalog = ref.watch(clockDisplayModeProvider);
    final localOffset = DateTime.now().timeZoneOffset;
    final relative = getRelativeOffset(localOffset, clock.utcOffset);

    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      DayNightIndicator(
                        isDaytime: clock.isDaytime,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          clock.cityName,
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${clock.countryName} \u2022 ${clock.abbreviation}',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    relative.isEmpty
                        ? context.l10n.sameTime
                        : '${getOffsetString(clock.utcOffset)}'
                            ' ($relative)',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.primary,
                    ),
                  ),
                  if (!isAnalog) ...[
                    const SizedBox(height: 8),
                    DigitalClockWidget(dateTime: clock.currentTime),
                  ],
                ],
              ),
            ),
            if (isAnalog)
              AnalogClockWidget(
                dateTime: clock.currentTime,
                size: 100,
              ),
          ],
        ),
      ),
    );
  }
}
