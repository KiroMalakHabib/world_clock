import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:world_clock/core/extensions/context_extensions.dart';
import 'package:world_clock/core/providers/clock_format_provider.dart';
import 'package:world_clock/core/utils/date_time_utils.dart';
import 'package:world_clock/features/converter/presentation/providers/converter_providers.dart';
import 'package:world_clock/features/favorites/presentation/providers/favorites_providers.dart';

class ConverterScreen extends ConsumerWidget {
  const ConverterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final from = ref.watch(fromTimezoneProvider);
    final to = ref.watch(toTimezoneProvider);
    final selectedTime = ref.watch(selectedTimeProvider);
    final convertedTime = ref.watch(convertedTimeProvider);
    final use24h = ref.watch(clockFormatProvider);
    final favorites = ref.watch(favoritesProvider);
    final zones =
        favorites.map((f) => f.timezoneName).toSet().toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.convertTime),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _ZoneCard(
            label: context.l10n.fromZone,
            selectedZone: from,
            zones: zones,
            onChanged: (v) =>
                ref.read(fromTimezoneProvider.notifier).update(v),
            context: context,
            child: _TimePicker(
              selectedTime: selectedTime,
              use24h: use24h,
              onChanged: (t) =>
                  ref.read(selectedTimeProvider.notifier).update(t),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: IconButton.filled(
              onPressed: () {
                if (from != null && to != null) {
                  ref.read(fromTimezoneProvider.notifier).update(to);
                  ref.read(toTimezoneProvider.notifier).update(from);
                }
              },
              icon: const Icon(Icons.swap_vert),
            ),
          ),
          const SizedBox(height: 8),
          _ZoneCard(
            label: context.l10n.toZone,
            selectedZone: to,
            zones: zones,
            onChanged: (v) =>
                ref.read(toTimezoneProvider.notifier).update(v),
            context: context,
            child: convertedTime != null
                ? _ConvertedResult(
                    convertedTime: convertedTime,
                    use24h: use24h,
                  )
                : null,
          ),
        ],
      ),
    );
  }
}

class _ZoneCard extends StatelessWidget {
  const _ZoneCard({
    required this.label,
    required this.selectedZone,
    required this.zones,
    required this.onChanged,
    required this.context,
    this.child,
  });

  final String label;
  final String? selectedZone;
  final List<String> zones;
  final ValueChanged<String> onChanged;
  final BuildContext context;
  final Widget? child;

  @override
  Widget build(BuildContext _) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: selectedZone,
              decoration: const InputDecoration(
                hintText: 'Select timezone',
                border: OutlineInputBorder(),
              ),
              isExpanded: true,
              items: zones
                  .map(
                    (z) => DropdownMenuItem(
                      value: z,
                      child: Text(
                        z.replaceAll('_', ' '),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) onChanged(value);
              },
            ),
            if (child != null) ...[
              const SizedBox(height: 12),
              child!,
            ],
          ],
        ),
      ),
    );
  }
}

class _TimePicker extends StatelessWidget {
  const _TimePicker({
    required this.selectedTime,
    required this.use24h,
    required this.onChanged,
  });

  final DateTime selectedTime;
  final bool use24h;
  final ValueChanged<DateTime> onChanged;

  @override
  Widget build(BuildContext context) {
    final hourStr =
        selectedTime.hour.toString().padLeft(2, '0');
    final minStr =
        selectedTime.minute.toString().padLeft(2, '0');

    return InkWell(
      onTap: () async {
        final time = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.fromDateTime(selectedTime),
        );
        if (time != null) {
          onChanged(
            DateTime(
              selectedTime.year,
              selectedTime.month,
              selectedTime.day,
              time.hour,
              time.minute,
            ),
          );
        }
      },
      child: InputDecorator(
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          suffixIcon: Icon(Icons.access_time),
        ),
        child: Text(
          use24h
              ? '$hourStr:$minStr'
              : TimeOfDay.fromDateTime(selectedTime).format(context),
        ),
      ),
    );
  }
}

class _ConvertedResult extends StatelessWidget {
  const _ConvertedResult({
    required this.convertedTime,
    required this.use24h,
  });

  final DateTime convertedTime;
  final bool use24h;

  @override
  Widget build(BuildContext context) {
    final tzTime = convertedTime is tz.TZDateTime
        ? convertedTime as tz.TZDateTime
        : tz.TZDateTime.from(convertedTime, tz.UTC);

    return Column(
      children: [
        const SizedBox(height: 4),
        Text(
          formatTime(tzTime, use24h: use24h),
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.primary,
                fontFeatures: [
                  const FontFeature.tabularFigures(),
                ],
              ),
        ),
        Text(
          formatDate(tzTime),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color:
                    Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}
