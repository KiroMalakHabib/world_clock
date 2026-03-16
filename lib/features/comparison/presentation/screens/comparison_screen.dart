import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:world_clock/core/extensions/context_extensions.dart';
import 'package:world_clock/core/providers/clock_format_provider.dart';
import 'package:world_clock/core/theme/app_colors.dart';
import 'package:world_clock/core/utils/date_time_utils.dart';
import 'package:world_clock/features/clock/presentation/providers/clock_providers.dart';
import 'package:world_clock/features/comparison/presentation/providers/comparison_providers.dart';
import 'package:world_clock/features/favorites/domain/entities/favorite_city.dart';
import 'package:world_clock/features/favorites/presentation/providers/favorites_providers.dart';

class ComparisonScreen extends ConsumerWidget {
  const ComparisonScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);
    final selected = ref.watch(selectedZonesProvider);
    ref.watch(clockTickProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.compareTimezones),
      ),
      body: Column(
        children: [
          // Zone selector chips
          Padding(
            padding: const EdgeInsetsDirectional.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.selectZonesToCompare,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: favorites.map((fav) {
                    final isSelected =
                        selected.any((s) => s.timezoneName == fav.timezoneName);
                    return FilterChip(
                      selected: isSelected,
                      label: Text(fav.cityName),
                      onSelected: (_) =>
                          ref.read(selectedZonesProvider.notifier).toggle(fav),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const Divider(),
          // Timeline comparison
          Expanded(
            child: selected.isEmpty
                ? Center(
                    child: Text(
                      context.l10n.selectZonesToCompare,
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  )
                : _TimelineComparison(zones: selected),
          ),
        ],
      ),
    );
  }
}

class _TimelineComparison extends ConsumerWidget {
  const _TimelineComparison({required this.zones});

  final List<FavoriteCity> zones;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final use24h = ref.watch(clockFormatProvider);

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: zones.length,
      itemBuilder: (context, index) {
        final zone = zones[index];
        final location = tz.getLocation(zone.timezoneName);
        final now = tz.TZDateTime.now(location);

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${zone.cityName} (${now.timeZoneName})',
                  style: context.textTheme.titleSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  formatTime(now, use24h: use24h),
                  style: context.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontFeatures: [const FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(height: 8),
                // 24-hour timeline bar
                SizedBox(
                  height: 32,
                  child: _HourBar(currentHour: now.hour),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _HourBar extends StatelessWidget {
  const _HourBar({required this.currentHour});

  final int currentHour;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: Row(
        children: List.generate(24, (hour) {
          final isBusinessHour = hour >= 9 && hour < 17;
          final isCurrent = hour == currentHour;
          return Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: isCurrent
                    ? context.colorScheme.primary
                    : isBusinessHour
                        ? AppColors.businessHours.withValues(alpha: 0.3)
                        : AppColors.outsideHours.withValues(alpha: 0.2),
                border: Border(
                  right: hour < 23
                      ? BorderSide(
                          color: context.colorScheme.outline
                              .withValues(alpha: 0.1),
                        )
                      : BorderSide.none,
                ),
              ),
              alignment: Alignment.center,
              child: isCurrent
                  ? Text(
                      '$hour',
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.onPrimary,
                        fontSize: 8,
                      ),
                    )
                  : null,
            ),
          );
        }),
      ),
    );
  }
}
