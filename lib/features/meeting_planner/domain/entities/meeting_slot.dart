import 'package:freezed_annotation/freezed_annotation.dart';

part 'meeting_slot.freezed.dart';

@freezed
abstract class MeetingSlot with _$MeetingSlot {
  const factory MeetingSlot({
    required int hourUtc,
    required Map<String, int> localHours,
    required double overlapScore,
  }) = _MeetingSlot;
}

@freezed
abstract class Participant with _$Participant {
  const factory Participant({
    required String label,
    required String timezoneName,
    @Default(9) int workStart,
    @Default(17) int workEnd,
  }) = _Participant;
}
