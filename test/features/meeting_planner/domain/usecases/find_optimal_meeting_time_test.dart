import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:world_clock/features/meeting_planner/domain/entities/meeting_slot.dart';
import 'package:world_clock/features/meeting_planner/domain/usecases/find_optimal_meeting_time.dart';

void main() {
  setUpAll(() {
    tz.initializeTimeZones();
  });

  group('findOptimalMeetingTimes', () {
    test('returns empty list when no participants', () {
      final result = findOptimalMeetingTimes([]);

      expect(result, isEmpty);
    });

    test('returns 24 slots for any non-empty participant list', () {
      final participants = [
        const Participant(
          label: 'Alice',
          timezoneName: 'America/New_York',
        ),
      ];

      final result = findOptimalMeetingTimes(participants);

      expect(result, hasLength(24));
    });

    test('participants in same timezone have 100% overlap during work hours',
        () {
      final participants = [
        const Participant(
          label: 'Alice',
          timezoneName: 'America/New_York',
          workStart: 9,
          workEnd: 17,
        ),
        const Participant(
          label: 'Bob',
          timezoneName: 'America/New_York',
          workStart: 9,
          workEnd: 17,
        ),
      ];

      final result = findOptimalMeetingTimes(participants);

      // The top-ranked slots should have 1.0 overlap score
      final bestSlots =
          result.where((slot) => slot.overlapScore == 1.0).toList();
      expect(bestSlots, isNotEmpty);

      // Verify local hours are the same for both participants in best slots
      for (final slot in bestSlots) {
        expect(slot.localHours['Alice'], slot.localHours['Bob']);
      }
    });

    test('participants in different timezones have partial overlap', () {
      // New York is UTC-5 (EST) or UTC-4 (EDT)
      // Tokyo is UTC+9
      // That's 13-14 hours apart, so very little work hour overlap
      final participants = [
        const Participant(
          label: 'New York',
          timezoneName: 'America/New_York',
          workStart: 9,
          workEnd: 17,
        ),
        const Participant(
          label: 'Tokyo',
          timezoneName: 'Asia/Tokyo',
          workStart: 9,
          workEnd: 17,
        ),
      ];

      final result = findOptimalMeetingTimes(participants);

      // There should be some slots with partial overlap (0.5 = one of two)
      final partialSlots =
          result.where((slot) => slot.overlapScore == 0.5).toList();
      expect(partialSlots, isNotEmpty);

      // Best slot should not have 100% overlap given the large time difference
      // (NY 9-17 and Tokyo 9-17 barely overlap in standard work hours)
      // Verify the results are sorted by overlap score descending
      for (var i = 0; i < result.length - 1; i++) {
        expect(result[i].overlapScore,
            greaterThanOrEqualTo(result[i + 1].overlapScore));
      }
    });

    test('slots are sorted by overlap score in descending order', () {
      final participants = [
        const Participant(
          label: 'London',
          timezoneName: 'Europe/London',
          workStart: 9,
          workEnd: 17,
        ),
        const Participant(
          label: 'Sydney',
          timezoneName: 'Australia/Sydney',
          workStart: 9,
          workEnd: 17,
        ),
        const Participant(
          label: 'New York',
          timezoneName: 'America/New_York',
          workStart: 9,
          workEnd: 17,
        ),
      ];

      final result = findOptimalMeetingTimes(participants);

      // Verify descending sort order
      for (var i = 0; i < result.length - 1; i++) {
        expect(
          result[i].overlapScore,
          greaterThanOrEqualTo(result[i + 1].overlapScore),
        );
      }
    });

    test('each slot contains local hours for all participants', () {
      final participants = [
        const Participant(
          label: 'Alice',
          timezoneName: 'America/New_York',
        ),
        const Participant(
          label: 'Bob',
          timezoneName: 'Europe/London',
        ),
        const Participant(
          label: 'Charlie',
          timezoneName: 'Asia/Tokyo',
        ),
      ];

      final result = findOptimalMeetingTimes(participants);

      for (final slot in result) {
        expect(slot.localHours, contains('Alice'));
        expect(slot.localHours, contains('Bob'));
        expect(slot.localHours, contains('Charlie'));
      }
    });

    test('local hours are always between 0 and 23', () {
      final participants = [
        const Participant(
          label: 'West',
          timezoneName: 'Pacific/Honolulu', // UTC-10
        ),
        const Participant(
          label: 'East',
          timezoneName: 'Pacific/Auckland', // UTC+12/+13
        ),
      ];

      final result = findOptimalMeetingTimes(participants);

      for (final slot in result) {
        for (final entry in slot.localHours.entries) {
          expect(entry.value, greaterThanOrEqualTo(0));
          expect(entry.value, lessThan(24));
        }
      }
    });

    test('single participant has 100% overlap for all work hours', () {
      final participants = [
        const Participant(
          label: 'Solo',
          timezoneName: 'Etc/UTC',
          workStart: 9,
          workEnd: 17,
        ),
      ];

      final result = findOptimalMeetingTimes(participants);

      final perfectSlots =
          result.where((slot) => slot.overlapScore == 1.0).toList();
      // Work hours 9-16 (workEnd is exclusive in the < check) = 8 slots
      expect(perfectSlots, hasLength(8));

      final zeroSlots =
          result.where((slot) => slot.overlapScore == 0.0).toList();
      expect(zeroSlots, hasLength(16));
    });

    test('custom work hours are respected', () {
      final participants = [
        const Participant(
          label: 'NightOwl',
          timezoneName: 'Etc/UTC',
          workStart: 18,
          workEnd: 23,
        ),
      ];

      final result = findOptimalMeetingTimes(participants);

      final perfectSlots =
          result.where((slot) => slot.overlapScore == 1.0).toList();
      // Work hours 18-22 = 5 hours
      expect(perfectSlots, hasLength(5));

      // Verify the perfect slots have local hours within 18-22
      for (final slot in perfectSlots) {
        final localHour = slot.localHours['NightOwl']!;
        expect(localHour, greaterThanOrEqualTo(18));
        expect(localHour, lessThan(23));
      }
    });

    test('hourUtc values cover all 24 hours', () {
      final participants = [
        const Participant(
          label: 'Test',
          timezoneName: 'Etc/UTC',
        ),
      ];

      final result = findOptimalMeetingTimes(participants);

      final utcHours = result.map((slot) => slot.hourUtc).toSet();
      expect(utcHours, hasLength(24));
      for (var h = 0; h < 24; h++) {
        expect(utcHours, contains(h));
      }
    });
  });
}
