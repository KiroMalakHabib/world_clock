import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:world_clock/features/search/data/datasources/city_search_datasource.dart';
import 'package:world_clock/features/search/domain/entities/city.dart';

part 'search_providers.g.dart';

@Riverpod(keepAlive: true)
CitySearchDatasource citySearchDatasource(Ref ref) {
  return CitySearchDatasource();
}

@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';

  void update(String query) => state = query;
}

@riverpod
Future<List<City>> searchResults(Ref ref) async {
  final query = ref.watch(searchQueryProvider);
  final datasource = ref.read(citySearchDatasourceProvider);
  return datasource.search(query);
}

@riverpod
Future<List<City>> allCities(Ref ref) async {
  final datasource = ref.read(citySearchDatasourceProvider);
  return datasource.loadCities();
}
