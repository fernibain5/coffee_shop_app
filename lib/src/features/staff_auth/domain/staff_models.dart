import 'package:freezed_annotation/freezed_annotation.dart';

part 'staff_models.freezed.dart';

enum StaffRole { superadmin, admin, manager, cashier }

@freezed
class StaffUser with _$StaffUser {
  const factory StaffUser({
    required String id,
    required String email,
    required String name,
    required StaffRole role,
    String? tenantId,
    String? storeId,
    required bool isActive,
  }) = _StaffUser;
}

@freezed
class StaffToken with _$StaffToken {
  const factory StaffToken({
    required String accessToken,
  }) = _StaffToken;
}
