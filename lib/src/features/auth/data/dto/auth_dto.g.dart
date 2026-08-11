// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CustomerDtoImpl _$$CustomerDtoImplFromJson(Map<String, dynamic> json) =>
    _$CustomerDtoImpl(
      id: json['id'] as String,
      tenantId: json['tenantId'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$$CustomerDtoImplToJson(_$CustomerDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tenantId': instance.tenantId,
      'email': instance.email,
      'name': instance.name,
      'isActive': instance.isActive,
    };

_$AuthTokenDtoImpl _$$AuthTokenDtoImplFromJson(Map<String, dynamic> json) =>
    _$AuthTokenDtoImpl(
      accessToken: json['accessToken'] as String,
    );

Map<String, dynamic> _$$AuthTokenDtoImplToJson(_$AuthTokenDtoImpl instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
    };

_$RegisterDtoImpl _$$RegisterDtoImplFromJson(Map<String, dynamic> json) =>
    _$RegisterDtoImpl(
      tenantSlug: json['tenantSlug'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$$RegisterDtoImplToJson(_$RegisterDtoImpl instance) =>
    <String, dynamic>{
      'tenantSlug': instance.tenantSlug,
      'email': instance.email,
      'password': instance.password,
      'name': instance.name,
    };

_$LoginDtoImpl _$$LoginDtoImplFromJson(Map<String, dynamic> json) =>
    _$LoginDtoImpl(
      tenantSlug: json['tenantSlug'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$$LoginDtoImplToJson(_$LoginDtoImpl instance) =>
    <String, dynamic>{
      'tenantSlug': instance.tenantSlug,
      'email': instance.email,
      'password': instance.password,
    };
