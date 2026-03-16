import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:world_clock/features/clock/data/datasources/timezone_local_datasource.dart';
import 'package:world_clock/features/clock/data/repositories/timezone_repository_impl.dart';
import 'package:world_clock/features/clock/domain/entities/world_clock.dart';
import 'package:world_clock/features/clock/domain/repositories/timezone_repository.dart';
import 'package:world_clock/features/favorites/presentation/providers/favorites_providers.dart';

part 'clock_providers.g.dart';

@Riverpod(keepAlive: true)
TimezoneLocalDatasource timezoneDatasource(Ref ref) {
  return TimezoneLocalDatasource();
}

@Riverpod(keepAlive: true)
TimezoneRepository timezoneRepository(Ref ref) {
  return TimezoneRepositoryImpl(ref.watch(timezoneDatasourceProvider));
}

@riverpod
Stream<DateTime> clockTick(Ref ref) {
  return Stream.periodic(
    const Duration(seconds: 1),
    (_) => DateTime.now().toUtc(),
  );
}

@riverpod
class ClockDisplayMode extends _$ClockDisplayMode {
  @override
  bool build() => true; // true = analog, false = digital

  void toggle() => state = !state;
}

@riverpod
List<WorldClock> activeClocks(Ref ref) {
  ref.watch(clockTickProvider);
  final favorites = ref.watch(favoritesProvider);
  final repository = ref.read(timezoneRepositoryProvider);

  return favorites.map((fav) {
    return repository
        .getWorldClock(
          cityName: fav.cityName,
          countryName: fav.countryName,
          timezoneName: fav.timezoneName,
          latitude: fav.latitude,
          longitude: fav.longitude,
        )
        .fold(
          (failure) => null,
          (clock) => clock,
        );
  }).whereType<WorldClock>().toList();
}
