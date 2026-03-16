import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:world_clock/features/favorites/domain/entities/favorite_city.dart';

part 'comparison_providers.g.dart';

@riverpod
class SelectedZones extends _$SelectedZones {
  @override
  List<FavoriteCity> build() => [];

  void toggle(FavoriteCity city) {
    if (state.any((c) => c.timezoneName == city.timezoneName)) {
      state = state
          .where((c) => c.timezoneName != city.timezoneName)
          .toList();
    } else if (state.length < 5) {
      state = [...state, city];
    }
  }

  void clear() => state = [];
}
