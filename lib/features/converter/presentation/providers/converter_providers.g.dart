// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'converter_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FromTimezone)
final fromTimezoneProvider = FromTimezoneProvider._();

final class FromTimezoneProvider
    extends $NotifierProvider<FromTimezone, String?> {
  FromTimezoneProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fromTimezoneProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fromTimezoneHash();

  @$internal
  @override
  FromTimezone create() => FromTimezone();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$fromTimezoneHash() => r'a3d3fe3e41a58f71781dc92ee3d16b6188d550e9';

abstract class _$FromTimezone extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(ToTimezone)
final toTimezoneProvider = ToTimezoneProvider._();

final class ToTimezoneProvider extends $NotifierProvider<ToTimezone, String?> {
  ToTimezoneProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'toTimezoneProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$toTimezoneHash();

  @$internal
  @override
  ToTimezone create() => ToTimezone();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$toTimezoneHash() => r'ab98ebaedafe6144b3d94218824806481875f714';

abstract class _$ToTimezone extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(SelectedTime)
final selectedTimeProvider = SelectedTimeProvider._();

final class SelectedTimeProvider
    extends $NotifierProvider<SelectedTime, DateTime> {
  SelectedTimeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedTimeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedTimeHash();

  @$internal
  @override
  SelectedTime create() => SelectedTime();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$selectedTimeHash() => r'52904f513a863acf3c11b43e44e98494435ad0a9';

abstract class _$SelectedTime extends $Notifier<DateTime> {
  DateTime build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<DateTime, DateTime>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime, DateTime>,
              DateTime,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(convertedTime)
final convertedTimeProvider = ConvertedTimeProvider._();

final class ConvertedTimeProvider
    extends $FunctionalProvider<DateTime?, DateTime?, DateTime?>
    with $Provider<DateTime?> {
  ConvertedTimeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'convertedTimeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$convertedTimeHash();

  @$internal
  @override
  $ProviderElement<DateTime?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DateTime? create(Ref ref) {
    return convertedTime(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime?>(value),
    );
  }
}

String _$convertedTimeHash() => r'6724758dd17912d2ba4904bb047599b07f3c8e64';
