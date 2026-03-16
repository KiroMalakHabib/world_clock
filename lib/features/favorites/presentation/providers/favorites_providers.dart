import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:world_clock/core/providers/shared_preferences_provider.dart';
import 'package:world_clock/features/favorites/domain/entities/favorite_city.dart';

part 'favorites_providers.g.dart';

const _favoritesKey = 'favorites';

@Riverpod(keepAlive: true)
class FavoritesNotifier extends _$FavoritesNotifier {
  @override
  List<FavoriteCity> build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final json = prefs.getString(_favoritesKey);
    if (json == null) return [];
    final list = jsonDecode(json) as List<dynamic>;
    return list
        .map((e) => FavoriteCity.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _save() async {
    final prefs = ref.read(sharedPreferencesProvider);
    final json = jsonEncode(state.map((e) => e.toJson()).toList());
    await prefs.setString(_favoritesKey, json);
  }

  Future<void> add(FavoriteCity city) async {
    final exists = state.any(
      (c) =>
          c.timezoneName == city.timezoneName &&
          c.cityName == city.cityName,
    );
    if (exists) return;
    state = [...state, city];
    await _save();
  }

  Future<void> remove(FavoriteCity city) async {
    state = state
        .where(
          (c) =>
              !(c.cityName == city.cityName &&
                  c.timezoneName == city.timezoneName),
        )
        .toList();
    await _save();
  }

  Future<void> togglePin(FavoriteCity city) async {
    state = state.map((c) {
      if (c.cityName == city.cityName && c.timezoneName == city.timezoneName) {
        return c.copyWith(isPinned: !c.isPinned);
      }
      return c;
    }).toList();
    // Sort: pinned first, then preserve order
    state = [
      ...state.where((c) => c.isPinned),
      ...state.where((c) => !c.isPinned),
    ];
    await _save();
  }

  Future<void> reorder(int oldIndex, int newIndex) async {
    final items = [...state];
    final item = items.removeAt(oldIndex);
    final adjustedIndex = newIndex > oldIndex ? newIndex - 1 : newIndex;
    items.insert(adjustedIndex, item);
    state = items;
    await _save();
  }

  bool isFavorite(String cityName, String timezoneName) {
    return state.any(
      (c) => c.cityName == cityName && c.timezoneName == timezoneName,
    );
  }
}
