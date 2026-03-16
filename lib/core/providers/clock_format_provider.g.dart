// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clock_format_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ClockFormatNotifier)
final clockFormatProvider = ClockFormatNotifierProvider._();

final class ClockFormatNotifierProvider
    extends $NotifierProvider<ClockFormatNotifier, bool> {
  ClockFormatNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clockFormatProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clockFormatNotifierHash();

  @$internal
  @override
  ClockFormatNotifier create() => ClockFormatNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$clockFormatNotifierHash() =>
    r'2a14e2ace74a8ca1d620949338878f2d23b4ecae';

abstract class _$ClockFormatNotifier extends $Notifier<bool> {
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
