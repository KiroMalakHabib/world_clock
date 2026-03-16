import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:world_clock/features/meeting_planner/domain/entities/meeting_slot.dart';
import 'package:world_clock/features/meeting_planner/domain/usecases/find_optimal_meeting_time.dart';

part 'meeting_planner_providers.g.dart';

@riverpod
class MeetingParticipants extends _$MeetingParticipants {
  @override
  List<Participant> build() => [];

  void add(Participant participant) {
    state = [...state, participant];
  }

  void remove(int index) {
    final items = [...state];
    items.removeAt(index);
    state = items;
  }

  void clear() => state = [];
}

@riverpod
List<MeetingSlot> optimalMeetingTimes(Ref ref) {
  final participants = ref.watch(meetingParticipantsProvider);
  if (participants.isEmpty) return [];
  return findOptimalMeetingTimes(participants);
}
