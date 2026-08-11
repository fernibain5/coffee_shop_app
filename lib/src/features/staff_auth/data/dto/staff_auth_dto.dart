import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:coffee_shop_app/src/features/staff_auth/domain/staff_models.dart';

part 'staff_auth_dto.freezed.dart';
part 'staff_auth_dto.g.dart';

// ── Response DTOs ─────────────────────────────────────────────────────────────

@freezed
class StaffTokenDto with _$StaffTokenDto {
  const StaffTokenDto._();

  const factory StaffTokenDto({
    required String accessToken,
  }) = _StaffTokenDto;

  factory StaffTokenDto.fromJson(Map<String, dynamic> json) =>
      _$StaffTokenDtoFromJson(json);

  StaffToken toDomain() => StaffToken(accessToken: accessToken);
}

@freezed
class StaffUserDto with _$StaffUserDto {
  const StaffUserDto._();

  const factory StaffUserDto({
    required String id,
    String? tenantId,
    String? storeId,
    required String email,
    required String name,
    required String role,
    required bool isActive,
  }) = _StaffUserDto;

  factory StaffUserDto.fromJson(Map<String, dynamic> json) =>
      _$StaffUserDtoFromJson(json);

  StaffUser toDomain() => StaffUser(
        id: id,
        tenantId: tenantId,
        storeId: storeId,
        email: email,
        name: name,
        role: _parseRole(role),
        isActive: isActive,
      );

  static StaffRole _parseRole(String raw) => StaffRole.values.firstWhere(
        (r) => r.name == raw,
        orElse: () => StaffRole.cashier,
      );
}

// ── Request DTOs ──────────────────────────────────────────────────────────────

@freezed
class StaffLoginDto with _$StaffLoginDto {
  const factory StaffLoginDto({
    String? tenantSlug,
    required String email,
    required String password,
  }) = _StaffLoginDto;

  factory StaffLoginDto.fromJson(Map<String, dynamic> json) =>
      _$StaffLoginDtoFromJson(json);
}
