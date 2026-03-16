import 'package:timezone/timezone.dart' as tz;
import 'package:world_clock/features/meeting_planner/domain/entities/meeting_slot.dart';

List<MeetingSlot> findOptimalMeetingTimes(List<Participant> participants) {
  if (participants.isEmpty) return [];

  final slots = <MeetingSlot>[];

  for (var hourUtc = 0; hourUtc < 24; hourUtc++) {
    final localHours = <String, int>{};
    var participantsInRange = 0;

    for (final participant in participants) {
      final location = tz.getLocation(participant.timezoneName);
      final now = tz.TZDateTime.now(location);
      final offsetHours = now.timeZoneOffset.inHours;
      final localHour = (hourUtc + offsetHours) % 24;
      localHours[participant.label] = localHour;

      if (localHour >= participant.workStart &&
          localHour < participant.workEnd) {
        participantsInRange++;
      }
    }

    final score = participantsInRange / participants.length;

    slots.add(
      MeetingSlot(
        hourUtc: hourUtc,
        localHours: localHours,
        overlapScore: score,
      ),
    );
  }

  slots.sort((a, b) => b.overlapScore.compareTo(a.overlapScore));
  return slots;
}
