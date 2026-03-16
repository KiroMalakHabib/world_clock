// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting_planner_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MeetingParticipants)
final meetingParticipantsProvider = MeetingParticipantsProvider._();

final class MeetingParticipantsProvider
    extends $NotifierProvider<MeetingParticipants, List<Participant>> {
  MeetingParticipantsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'meetingParticipantsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$meetingParticipantsHash();

  @$internal
  @override
  MeetingParticipants create() => MeetingParticipants();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Participant> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Participant>>(value),
    );
  }
}

String _$meetingParticipantsHash() =>
    r'f0930e75042bf0e3fe3d57aba1037f37b4cf10bd';

abstract class _$MeetingParticipants extends $Notifier<List<Participant>> {
  List<Participant> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<List<Participant>, List<Participant>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Participant>, List<Participant>>,
              List<Participant>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(optimalMeetingTimes)
final optimalMeetingTimesProvider = OptimalMeetingTimesProvider._();

final class OptimalMeetingTimesProvider
    extends
        $FunctionalProvider<
          List<MeetingSlot>,
          List<MeetingSlot>,
          List<MeetingSlot>
        >
    with $Provider<List<MeetingSlot>> {
  OptimalMeetingTimesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'optimalMeetingTimesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$optimalMeetingTimesHash();

  @$internal
  @override
  $ProviderElement<List<MeetingSlot>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<MeetingSlot> create(Ref ref) {
    return optimalMeetingTimes(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<MeetingSlot> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<MeetingSlot>>(value),
    );
  }
}

String _$optimalMeetingTimesHash() =>
    r'c90d2907553c9af4a4deab45361f56bc59b7394b';
