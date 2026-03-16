// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comparison_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SelectedZones)
final selectedZonesProvider = SelectedZonesProvider._();

final class SelectedZonesProvider
    extends $NotifierProvider<SelectedZones, List<FavoriteCity>> {
  SelectedZonesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedZonesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedZonesHash();

  @$internal
  @override
  SelectedZones create() => SelectedZones();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<FavoriteCity> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<FavoriteCity>>(value),
    );
  }
}

String _$selectedZonesHash() => r'c17811c660bded3730bfba8095d5ca693918c73b';

abstract class _$SelectedZones extends $Notifier<List<FavoriteCity>> {
  List<FavoriteCity> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<List<FavoriteCity>, List<FavoriteCity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<FavoriteCity>, List<FavoriteCity>>,
              List<FavoriteCity>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
