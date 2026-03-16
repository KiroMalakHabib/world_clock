import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const factory Failure.cache({required String message}) = CacheFailure;
  const factory Failure.timezone({required String message}) = TimezoneFailure;
  const factory Failure.unknown({required String message}) = UnknownFailure;
}
