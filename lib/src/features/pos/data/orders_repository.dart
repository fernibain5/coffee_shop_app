import 'package:coffee_shop_app/src/features/pos/data/dto/create_order_dto.dart';
import 'package:coffee_shop_app/src/features/pos/data/dto/create_payment_dto.dart';
import 'package:coffee_shop_app/src/features/pos/domain/order_models.dart';

abstract class OrdersRepository {
  Future<OrderModel> createOrder(CreateOrderDto dto);
  Future<OrderModel> recordPayment(String orderId, CreatePaymentDto dto);
}
