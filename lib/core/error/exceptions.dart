class CacheException implements Exception {
  const CacheException(this.message);
  final String message;

  @override
  String toString() => 'CacheException: $message';
}

class TimezoneException implements Exception {
  const TimezoneException(this.message);
  final String message;

  @override
  String toString() => 'TimezoneException: $message';
}
