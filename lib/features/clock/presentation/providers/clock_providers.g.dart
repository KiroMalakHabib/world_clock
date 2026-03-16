// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clock_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(timezoneDatasource)
final timezoneDatasourceProvider = TimezoneDatasourceProvider._();

final class TimezoneDatasourceProvider
    extends
        $FunctionalProvider<
          TimezoneLocalDatasource,
          TimezoneLocalDatasource,
          TimezoneLocalDatasource
        >
    with $Provider<TimezoneLocalDatasource> {
  TimezoneDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timezoneDatasourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timezoneDatasourceHash();

  @$internal
  @override
  $ProviderElement<TimezoneLocalDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TimezoneLocalDatasource create(Ref ref) {
    return timezoneDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TimezoneLocalDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TimezoneLocalDatasource>(value),
    );
  }
}

String _$timezoneDatasourceHash() =>
    r'e8ae00191a3313c080f3def0908326fe40ec5e41';

@ProviderFor(timezoneRepository)
final timezoneRepositoryProvider = TimezoneRepositoryProvider._();

final class TimezoneRepositoryProvider
    extends
        $FunctionalProvider<
          TimezoneRepository,
          TimezoneRepository,
          TimezoneRepository
        >
    with $Provider<TimezoneRepository> {
  TimezoneRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timezoneRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timezoneRepositoryHash();

  @$internal
  @override
  $ProviderElement<TimezoneRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TimezoneRepository create(Ref ref) {
    return timezoneRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TimezoneRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TimezoneRepository>(value),
    );
  }
}

String _$timezoneRepositoryHash() =>
    r'93d701482b17db54e4269cf714e4747941155668';

@ProviderFor(clockTick)
final clockTickProvider = ClockTickProvider._();

final class ClockTickProvider
    extends
        $FunctionalProvider<AsyncValue<DateTime>, DateTime, Stream<DateTime>>
    with $FutureModifier<DateTime>, $StreamProvider<DateTime> {
  ClockTickProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clockTickProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clockTickHash();

  @$internal
  @override
  $StreamProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<DateTime> create(Ref ref) {
    return clockTick(ref);
  }
}

String _$clockTickHash() => r'cfc0427ae7fa7d1fdb20ac0e34dc295705e5286f';

@ProviderFor(ClockDisplayMode)
final clockDisplayModeProvider = ClockDisplayModeProvider._();

final class ClockDisplayModeProvider
    extends $NotifierProvider<ClockDisplayMode, bool> {
  ClockDisplayModeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clockDisplayModeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clockDisplayModeHash();

  @$internal
  @override
  ClockDisplayMode create() => ClockDisplayMode();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$clockDisplayModeHash() => r'20c259123f9e2cef07eb61c2635e4f214a66deb4';

abstract class _$ClockDisplayMode extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(activeClocks)
final activeClocksProvider = ActiveClocksProvider._();

final class ActiveClocksProvider
    extends
        $FunctionalProvider<
          List<WorldClock>,
          List<WorldClock>,
          List<WorldClock>
        >
    with $Provider<List<WorldClock>> {
  ActiveClocksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeClocksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeClocksHash();

  @$internal
  @override
  $ProviderElement<List<WorldClock>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<WorldClock> create(Ref ref) {
    return activeClocks(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<WorldClock> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<WorldClock>>(value),
    );
  }
}

String _$activeClocksHash() => r'18e375e924b2f7ae952fecc4f66ad7d7cf86d67c';
