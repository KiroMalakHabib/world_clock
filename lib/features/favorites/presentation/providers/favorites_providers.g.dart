// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorites_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FavoritesNotifier)
final favoritesProvider = FavoritesNotifierProvider._();

final class FavoritesNotifierProvider
    extends $NotifierProvider<FavoritesNotifier, List<FavoriteCity>> {
  FavoritesNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoritesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoritesNotifierHash();

  @$internal
  @override
  FavoritesNotifier create() => FavoritesNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<FavoriteCity> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<FavoriteCity>>(value),
    );
  }
}

String _$favoritesNotifierHash() => r'1d3fc18dc4181d5d20ab491fef7cfaecf305e081';

abstract class _$FavoritesNotifier extends $Notifier<List<FavoriteCity>> {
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
