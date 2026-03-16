import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:world_clock/core/extensions/context_extensions.dart';
import 'package:world_clock/features/favorites/presentation/providers/favorites_providers.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.favoritesTab),
      ),
      body: favorites.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.star_outline,
                    size: 64,
                    color: context.colorScheme.onSurfaceVariant
                        .withValues(alpha: 0.4),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    context.l10n.noFavorites,
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : ReorderableListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favorites.length,
              onReorder: (oldIndex, newIndex) {
                unawaited(
                  ref
                      .read(favoritesProvider.notifier)
                      .reorder(oldIndex, newIndex),
                );
              },
              itemBuilder: (context, index) {
                final fav = favorites[index];
                return Card(
                  key: ValueKey('${fav.cityName}_${fav.timezoneName}'),
                  child: ListTile(
                    leading: Icon(
                      fav.isPinned ? Icons.push_pin : Icons.location_city,
                      color: fav.isPinned ? context.colorScheme.primary : null,
                    ),
                    title: Text(fav.cityName),
                    subtitle: Text(
                      '${fav.countryName} \u2022 ${fav.timezoneName}',
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        final notifier =
                            ref.read(favoritesProvider.notifier);
                        switch (value) {
                          case 'pin':
                            unawaited(notifier.togglePin(fav));
                          case 'remove':
                            unawaited(notifier.remove(fav));
                        }
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'pin',
                          child: Text(
                            fav.isPinned
                                ? context.l10n.unpinFromTop
                                : context.l10n.pinToTop,
                          ),
                        ),
                        PopupMenuItem(
                          value: 'remove',
                          child: Text(context.l10n.removeFavorite),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
