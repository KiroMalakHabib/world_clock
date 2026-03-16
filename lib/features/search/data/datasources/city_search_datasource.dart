import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:world_clock/features/search/domain/entities/city.dart';

class CitySearchDatasource {
  List<City>? _cachedCities;

  Future<List<City>> loadCities() async {
    if (_cachedCities != null) return _cachedCities!;

    final jsonString = await rootBundle.loadString('assets/data/cities.json');
    final jsonList = jsonDecode(jsonString) as List<dynamic>;
    _cachedCities = jsonList
        .map((e) => City.fromJson(e as Map<String, dynamic>))
        .toList();
    return _cachedCities!;
  }

  Future<List<City>> search(String query) async {
    final cities = await loadCities();
    if (query.isEmpty) return cities;

    final lowerQuery = query.toLowerCase();
    return cities.where((city) {
      return city.name.toLowerCase().contains(lowerQuery) ||
          city.country.toLowerCase().contains(lowerQuery) ||
          city.timezone.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}
