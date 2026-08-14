import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:coffee_shop_app/src/features/pos/domain/order_models.dart';

part 'order_dto.freezed.dart';
part 'order_dto.g.dart';

@freezed
class OrderItemDto with _$OrderItemDto {
  const OrderItemDto._();

  const factory OrderItemDto({
    required String id,
    required String productId,
    required String productName,
    required int unitPrice,
    required int quantity,
    required int lineTotal,
  }) = _OrderItemDto;

  factory OrderItemDto.fromJson(Map<String, dynamic> json) =>
      _$OrderItemDtoFromJson(json);

  OrderItemModel toDomain() => OrderItemModel(
        id: id,
        productId: productId,
        productName: productName,
        unitPrice: unitPrice,
        quantity: quantity,
        lineTotal: lineTotal,
      );
}

@freezed
class OrderDto with _$OrderDto {
  const OrderDto._();

  const factory OrderDto({
    required String id,
    required String storeId,
    required String channel,
    String? paymentSource,
    required String status,
    required int total,
    @Default([]) List<OrderItemDto> items,
  }) = _OrderDto;

  factory OrderDto.fromJson(Map<String, dynamic> json) =>
      _$OrderDtoFromJson(json);

  OrderModel toDomain() => OrderModel(
        id: id,
        storeId: storeId,
        channel: channel,
        paymentSource: paymentSource,
        status: status,
        total: total,
        items: items.map((i) => i.toDomain()).toList(),
      );
}
