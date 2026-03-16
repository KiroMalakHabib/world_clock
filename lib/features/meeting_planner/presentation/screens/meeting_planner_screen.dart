import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:world_clock/core/extensions/context_extensions.dart';
import 'package:world_clock/core/theme/app_colors.dart';
import 'package:world_clock/features/favorites/presentation/providers/favorites_providers.dart';
import 'package:world_clock/features/meeting_planner/domain/entities/meeting_slot.dart';
import 'package:world_clock/features/meeting_planner/presentation/providers/meeting_planner_providers.dart';

class MeetingPlannerScreen extends ConsumerWidget {
  const MeetingPlannerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final participants = ref.watch(meetingParticipantsProvider);
    final slots = ref.watch(optimalMeetingTimesProvider);
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.meetingPlannerTitle),
        actions: [
          if (participants.isNotEmpty)
            IconButton(
              onPressed: () =>
                  ref.read(meetingParticipantsProvider.notifier).clear(),
              icon: const Icon(Icons.clear_all),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // Add participant section
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.addParticipant,
                    style: context.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: favorites.map((fav) {
                      final alreadyAdded = participants.any(
                        (p) => p.timezoneName == fav.timezoneName,
                      );
                      return ActionChip(
                        avatar: Icon(
                          alreadyAdded ? Icons.check : Icons.add,
                          size: 18,
                        ),
                        label: Text(fav.cityName),
                        onPressed: alreadyAdded
                            ? null
                            : () {
                                ref
                                    .read(
                                      meetingParticipantsProvider.notifier,
                                    )
                                    .add(
                                      Participant(
                                        label: fav.cityName,
                                        timezoneName: fav.timezoneName,
                                      ),
                                    );
                              },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          // Active participants
          if (participants.isNotEmpty) ...[
            const SizedBox(height: 8),
            ...participants.asMap().entries.map((entry) {
              return Card(
                child: ListTile(
                  title: Text(entry.value.label),
                  subtitle: Text(
                    '${context.l10n.workingHours}: '
                    '${entry.value.workStart}:00 - ${entry.value.workEnd}:00',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: () => ref
                        .read(meetingParticipantsProvider.notifier)
                        .remove(entry.key),
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),
            // Results
            Text(
              context.l10n.bestMeetingTimes,
              style: context.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            ...slots.take(6).map((slot) => _SlotCard(slot: slot)),
          ],
        ],
      ),
    );
  }
}

class _SlotCard extends StatelessWidget {
  const _SlotCard({required this.slot});

  final MeetingSlot slot;

  @override
  Widget build(BuildContext context) {
    final scorePercent = (slot.overlapScore * 100).round();
    final color = slot.overlapScore >= 1.0
        ? AppColors.businessHours
        : slot.overlapScore >= 0.5
            ? Colors.orange
            : Colors.red;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  '${slot.hourUtc.toString().padLeft(2, '0')}:00 UTC',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '$scorePercent%',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: color,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...slot.localHours.entries.map((entry) {
              final hour = entry.value;
              final isWorkHour = hour >= 9 && hour < 17;
              return Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 2),
                child: Row(
                  children: [
                    Icon(
                      isWorkHour ? Icons.check_circle : Icons.cancel,
                      size: 14,
                      color: isWorkHour
                          ? AppColors.businessHours
                          : Colors.red.shade300,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${entry.key}: ${hour.toString().padLeft(2, '0')}:00',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
