import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_models.freezed.dart';

@freezed
class OrderItemModel with _$OrderItemModel {
  const factory OrderItemModel({
    required String id,
    required String productId,
    required String productName,
    required int unitPrice,
    required int quantity,
    required int lineTotal,
  }) = _OrderItemModel;
}

@freezed
class OrderModel with _$OrderModel {
  const factory OrderModel({
    required String id,
    required String storeId,
    required String channel,
    String? paymentSource,
    required String status,
    required int total,
    @Default([]) List<OrderItemModel> items,
  }) = _OrderModel;
}
