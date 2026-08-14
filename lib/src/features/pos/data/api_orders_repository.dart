import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:coffee_shop_app/src/features/pos/data/dto/create_order_dto.dart';
import 'package:coffee_shop_app/src/features/pos/data/dto/create_payment_dto.dart';
import 'package:coffee_shop_app/src/features/pos/data/dto/order_dto.dart';
import 'package:coffee_shop_app/src/features/pos/data/orders_repository.dart';
import 'package:coffee_shop_app/src/features/pos/domain/order_models.dart';
import 'package:coffee_shop_app/src/utils/dio_client.dart';

part 'api_orders_repository.g.dart';

class ApiOrdersRepository implements OrdersRepository {
  ApiOrdersRepository(this._dio);

  final Dio _dio;

  static const _ordersPath = '/orders';

  @override
  Future<OrderModel> createOrder(CreateOrderDto dto) async {
    final response = await _dio.post(_ordersPath, data: dto.toJson());
    return OrderDto.fromJson(response.data as Map<String, dynamic>).toDomain();
  }

  @override
  Future<OrderModel> recordPayment(String orderId, CreatePaymentDto dto) async {
    final response = await _dio.post(
      '$_ordersPath/$orderId/payment',
      data: dto.toJson(),
    );
    return OrderDto.fromJson(response.data as Map<String, dynamic>).toDomain();
  }
}

@Riverpod(keepAlive: true)
OrdersRepository ordersRepository(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  return ApiOrdersRepository(dio);
}
