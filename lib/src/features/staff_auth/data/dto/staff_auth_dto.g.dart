// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_auth_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StaffTokenDtoImpl _$$StaffTokenDtoImplFromJson(Map<String, dynamic> json) =>
    _$StaffTokenDtoImpl(
      accessToken: json['accessToken'] as String,
    );

Map<String, dynamic> _$$StaffTokenDtoImplToJson(_$StaffTokenDtoImpl instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
    };

_$StaffUserDtoImpl _$$StaffUserDtoImplFromJson(Map<String, dynamic> json) =>
    _$StaffUserDtoImpl(
      id: json['id'] as String,
      tenantId: json['tenantId'] as String?,
      storeId: json['storeId'] as String?,
      email: json['email'] as String,
      name: json['name'] as String,
      role: json['role'] as String,
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$$StaffUserDtoImplToJson(_$StaffUserDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tenantId': instance.tenantId,
      'storeId': instance.storeId,
      'email': instance.email,
      'name': instance.name,
      'role': instance.role,
      'isActive': instance.isActive,
    };

_$StaffLoginDtoImpl _$$StaffLoginDtoImplFromJson(Map<String, dynamic> json) =>
    _$StaffLoginDtoImpl(
      tenantSlug: json['tenantSlug'] as String?,
      email: json['email'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$$StaffLoginDtoImplToJson(_$StaffLoginDtoImpl instance) =>
    <String, dynamic>{
      'tenantSlug': instance.tenantSlug,
      'email': instance.email,
      'password': instance.password,
    };
