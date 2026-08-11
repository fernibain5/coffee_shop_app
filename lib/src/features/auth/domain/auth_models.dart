import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_models.freezed.dart';

@freezed
sealed class Customer with _$Customer {
  const factory Customer({
    required String id,
    required String tenantId,
    required String email,
    required String name,
    required bool isActive,
  }) = _Customer;
}

@freezed
class AuthToken with _$AuthToken {
  const factory AuthToken({
    required String accessToken,
  }) = _AuthToken;
}
