import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:coffee_shop_app/src/features/pos/application/cart_controller.dart';
import 'package:coffee_shop_app/src/features/pos/data/api_orders_repository.dart';
import 'package:coffee_shop_app/src/features/pos/data/dto/create_order_dto.dart';
import 'package:coffee_shop_app/src/features/pos/data/dto/create_payment_dto.dart';
import 'package:coffee_shop_app/src/features/pos/domain/order_models.dart';
import 'package:coffee_shop_app/src/features/staff_auth/application/staff_auth_service.dart';
import 'package:coffee_shop_app/src/features/staff_settings/application/device_settings_service.dart';
import 'package:coffee_shop_app/src/features/staff_settings/domain/device_mode.dart';

part 'order_submission_controller.g.dart';

/// Holds the lifecycle of a single sale: submitting the order, then
/// recording its payment. `state.value` is the created order once
/// [submitOrder] succeeds (still unpaid), and the updated (paid) order once
/// [recordPayment] succeeds.
@riverpod
class OrderSubmissionController extends _$OrderSubmissionController {
  @override
  FutureOr<OrderModel?> build() => null;

  Future<void> submitOrder() async {
    final cart = ref.read(cartControllerProvider);
    if (cart.isEmpty) return;

    final storeId = ref.read(staffAuthServiceProvider).currentUser?.storeId;
    if (storeId == null) {
      state = AsyncError(
        StateError(
          'No store assigned to this staff account — orders cannot be placed.',
        ),
        StackTrace.current,
      );
      return;
    }

    final channel =
        ref.read(deviceModeControllerProvider).valueOrNull?.channel ??
            DeviceMode.cashier.channel;

    final dto = CreateOrderDto(
      storeId: storeId,
      channel: channel,
      items: [
        for (final item in cart)
          CreateOrderItemDto(
            productId: item.product.id,
            quantity: item.quantity,
            modifierOptionIds: item.selectedOptionIds,
          ),
      ],
    );

    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final order = await ref.read(ordersRepositoryProvider).createOrder(dto);
      ref.read(cartControllerProvider.notifier).clear();
      return order;
    });
  }

  Future<void> recordPayment({
    required String orderId,
    required String paymentSource,
    required int amount,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(ordersRepositoryProvider).recordPayment(
            orderId,
            CreatePaymentDto(amount: amount, paymentSource: paymentSource),
          ),
    );
  }

  void reset() => state = const AsyncData(null);
}
