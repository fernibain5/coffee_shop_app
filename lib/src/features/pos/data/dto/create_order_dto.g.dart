// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_order_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreateOrderItemDtoImpl _$$CreateOrderItemDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CreateOrderItemDtoImpl(
      productId: json['productId'] as String,
      quantity: (json['quantity'] as num).toInt(),
      modifierOptionIds: (json['modifierOptionIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$CreateOrderItemDtoImplToJson(
        _$CreateOrderItemDtoImpl instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'quantity': instance.quantity,
      'modifierOptionIds': instance.modifierOptionIds,
    };

_$CreateOrderDtoImpl _$$CreateOrderDtoImplFromJson(Map<String, dynamic> json) =>
    _$CreateOrderDtoImpl(
      storeId: json['storeId'] as String,
      channel: json['channel'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => CreateOrderItemDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CreateOrderDtoImplToJson(
        _$CreateOrderDtoImpl instance) =>
    <String, dynamic>{
      'storeId': instance.storeId,
      'channel': instance.channel,
      'items': instance.items,
    };
