// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CategoryDtoImpl _$$CategoryDtoImplFromJson(Map<String, dynamic> json) =>
    _$CategoryDtoImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      sortOrder: (json['sortOrder'] as num).toInt(),
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$$CategoryDtoImplToJson(_$CategoryDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sortOrder': instance.sortOrder,
      'isActive': instance.isActive,
    };

_$ModifierOptionDtoImpl _$$ModifierOptionDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ModifierOptionDtoImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      priceDelta: (json['priceDelta'] as num).toInt(),
      sortOrder: (json['sortOrder'] as num).toInt(),
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$$ModifierOptionDtoImplToJson(
        _$ModifierOptionDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'priceDelta': instance.priceDelta,
      'sortOrder': instance.sortOrder,
      'isActive': instance.isActive,
    };

_$ModifierGroupDtoImpl _$$ModifierGroupDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ModifierGroupDtoImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      minSelect: (json['minSelect'] as num).toInt(),
      maxSelect: (json['maxSelect'] as num?)?.toInt(),
      allowQuantity: json['allowQuantity'] as bool,
      sortOrder: (json['sortOrder'] as num).toInt(),
      options: (json['options'] as List<dynamic>)
          .map((e) => ModifierOptionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ModifierGroupDtoImplToJson(
        _$ModifierGroupDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'minSelect': instance.minSelect,
      'maxSelect': instance.maxSelect,
      'allowQuantity': instance.allowQuantity,
      'sortOrder': instance.sortOrder,
      'options': instance.options,
    };

_$ProductDtoImpl _$$ProductDtoImplFromJson(Map<String, dynamic> json) =>
    _$ProductDtoImpl(
      id: json['id'] as String,
      categoryId: json['categoryId'] as String?,
      name: json['name'] as String,
      description: json['description'] as String?,
      basePrice: (json['basePrice'] as num).toInt(),
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$$ProductDtoImplToJson(_$ProductDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'categoryId': instance.categoryId,
      'name': instance.name,
      'description': instance.description,
      'basePrice': instance.basePrice,
      'isActive': instance.isActive,
    };

_$ProductDetailDtoImpl _$$ProductDetailDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductDetailDtoImpl(
      id: json['id'] as String,
      categoryId: json['categoryId'] as String?,
      name: json['name'] as String,
      description: json['description'] as String?,
      basePrice: (json['basePrice'] as num).toInt(),
      isActive: json['isActive'] as bool,
      modifierGroups: (json['modifierGroups'] as List<dynamic>)
          .map((e) => ModifierGroupDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ProductDetailDtoImplToJson(
        _$ProductDetailDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'categoryId': instance.categoryId,
      'name': instance.name,
      'description': instance.description,
      'basePrice': instance.basePrice,
      'isActive': instance.isActive,
      'modifierGroups': instance.modifierGroups,
    };
