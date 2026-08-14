import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_order_dto.freezed.dart';
part 'create_order_dto.g.dart';

@freezed
class CreateOrderItemDto with _$CreateOrderItemDto {
  const factory CreateOrderItemDto({
    required String productId,
    required int quantity,
    @Default([]) List<String> modifierOptionIds,
  }) = _CreateOrderItemDto;

  factory CreateOrderItemDto.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderItemDtoFromJson(json);
}

@freezed
class CreateOrderDto with _$CreateOrderDto {
  const factory CreateOrderDto({
    required String storeId,
    required String channel,
    required List<CreateOrderItemDto> items,
  }) = _CreateOrderDto;

  factory CreateOrderDto.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderDtoFromJson(json);
}
