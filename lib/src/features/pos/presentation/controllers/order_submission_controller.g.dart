// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_submission_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$orderSubmissionControllerHash() =>
    r'9a87904fd41dab2b73208f484a59ba9d0738c0a5';

/// Holds the lifecycle of a single sale: submitting the order, then
/// recording its payment. `state.value` is the created order once
/// [submitOrder] succeeds (still unpaid), and the updated (paid) order once
/// [recordPayment] succeeds.
///
/// Copied from [OrderSubmissionController].
@ProviderFor(OrderSubmissionController)
final orderSubmissionControllerProvider = AutoDisposeAsyncNotifierProvider<
    OrderSubmissionController, OrderModel?>.internal(
  OrderSubmissionController.new,
  name: r'orderSubmissionControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$orderSubmissionControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OrderSubmissionController = AutoDisposeAsyncNotifier<OrderModel?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
