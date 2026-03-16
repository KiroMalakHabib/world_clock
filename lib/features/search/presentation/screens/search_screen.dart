import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:world_clock/core/extensions/context_extensions.dart';
import 'package:world_clock/features/favorites/domain/entities/favorite_city.dart';
import 'package:world_clock/features/favorites/presentation/providers/favorites_providers.dart';
import 'package:world_clock/features/search/domain/entities/city.dart';
import 'package:world_clock/features/search/presentation/providers/search_providers.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = ref.watch(searchResultsProvider);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: context.l10n.searchHint,
            border: InputBorder.none,
          ),
          onChanged: (value) =>
              ref.read(searchQueryProvider.notifier).update(value),
        ),
        actions: [
          if (_controller.text.isNotEmpty)
            IconButton(
              onPressed: () {
                _controller.clear();
                ref.read(searchQueryProvider.notifier).update('');
              },
              icon: const Icon(Icons.clear),
            ),
        ],
      ),
      body: results.when(
        data: (cities) {
          if (cities.isEmpty) {
            return Center(
              child: Text(context.l10n.noResults),
            );
          }
          return ListView.builder(
            itemCount: cities.length,
            itemBuilder: (context, index) {
              final city = cities[index];
              final isFavorite = ref
                  .watch(favoritesProvider.notifier)
                  .isFavorite(city.name, city.timezone);
              return _CityTile(city: city, isFavorite: isFavorite);
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('$error')),
      ),
    );
  }
}

class _CityTile extends ConsumerWidget {
  const _CityTile({required this.city, required this.isFavorite});

  final City city;
  final bool isFavorite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      leading: const Icon(Icons.location_city),
      title: Text(city.name),
      subtitle: Text('${city.country} \u2022 ${city.timezone}'),
      trailing: IconButton(
        icon: Icon(
          isFavorite ? Icons.check_circle : Icons.add_circle_outline,
          color: isFavorite
              ? context.colorScheme.primary
              : context.colorScheme.onSurfaceVariant,
        ),
        onPressed: () {
          final notifier = ref.read(favoritesProvider.notifier);
          if (isFavorite) {
            unawaited(notifier.remove(
              FavoriteCity(
                cityName: city.name,
                countryName: city.country,
                timezoneName: city.timezone,
                latitude: city.latitude,
                longitude: city.longitude,
              ),
            ));
          } else {
            unawaited(notifier.add(
              FavoriteCity(
                cityName: city.name,
                countryName: city.country,
                timezoneName: city.timezone,
                latitude: city.latitude,
                longitude: city.longitude,
              ),
            ));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${city.name} ${context.l10n.addToFavorites}'),
                duration: const Duration(seconds: 1),
              ),
            );
          }
        },
      ),
    );
  }
}
