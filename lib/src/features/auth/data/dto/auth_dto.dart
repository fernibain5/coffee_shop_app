import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:coffee_shop_app/src/features/auth/domain/auth_models.dart';

part 'auth_dto.freezed.dart';
part 'auth_dto.g.dart';

// ── Response DTOs ─────────────────────────────────────────────────────────────

@freezed
class CustomerDto with _$CustomerDto {
  const CustomerDto._();

  const factory CustomerDto({
    required String id,
    required String tenantId,
    required String email,
    required String name,
    required bool isActive,
  }) = _CustomerDto;

  factory CustomerDto.fromJson(Map<String, dynamic> json) =>
      _$CustomerDtoFromJson(json);

  Customer toDomain() => Customer(
        id: id,
        tenantId: tenantId,
        email: email,
        name: name,
        isActive: isActive,
      );
}

@freezed
class AuthTokenDto with _$AuthTokenDto {
  const AuthTokenDto._();

  const factory AuthTokenDto({
    required String accessToken,
  }) = _AuthTokenDto;

  factory AuthTokenDto.fromJson(Map<String, dynamic> json) =>
      _$AuthTokenDtoFromJson(json);

  AuthToken toDomain() => AuthToken(accessToken: accessToken);
}

// ── Request DTOs ──────────────────────────────────────────────────────────────

@freezed
class RegisterDto with _$RegisterDto {
  const factory RegisterDto({
    required String tenantSlug,
    required String email,
    required String password,
    required String name,
  }) = _RegisterDto;

  factory RegisterDto.fromJson(Map<String, dynamic> json) =>
      _$RegisterDtoFromJson(json);
}

@freezed
class LoginDto with _$LoginDto {
  const factory LoginDto({
    required String tenantSlug,
    required String email,
    required String password,
  }) = _LoginDto;

  factory LoginDto.fromJson(Map<String, dynamic> json) =>
      _$LoginDtoFromJson(json);
}
