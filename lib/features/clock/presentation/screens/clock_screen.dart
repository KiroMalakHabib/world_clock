import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:world_clock/core/extensions/context_extensions.dart';
import 'package:world_clock/features/clock/presentation/providers/clock_providers.dart';
import 'package:world_clock/features/clock/presentation/widgets/clock_card.dart';

class ClockScreen extends ConsumerWidget {
  const ClockScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clocks = ref.watch(activeClocksProvider);
    final isAnalog = ref.watch(clockDisplayModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.appTitle),
        actions: [
          IconButton(
            onPressed: () =>
                ref.read(clockDisplayModeProvider.notifier).toggle(),
            icon: Icon(isAnalog ? Icons.watch_outlined : Icons.access_time),
            tooltip:
                isAnalog ? context.l10n.digitalClock : context.l10n.analogClock,
          ),
          IconButton(
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: clocks.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.public,
                    size: 64,
                    color: context.colorScheme.onSurfaceVariant.withValues(
                      alpha: 0.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    context.l10n.noClocks,
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: clocks.length,
              itemBuilder: (context, index) =>
                  ClockCard(clock: clocks[index]),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/search'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
