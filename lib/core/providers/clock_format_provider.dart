import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:world_clock/core/providers/shared_preferences_provider.dart';

part 'clock_format_provider.g.dart';

const _formatKey = 'use_24h_format';

@Riverpod(keepAlive: true)
class ClockFormatNotifier extends _$ClockFormatNotifier {
  @override
  bool build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return prefs.getBool(_formatKey) ?? true;
  }

  Future<void> toggle() async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setBool(_formatKey, !state);
    state = !state;
  }
}
