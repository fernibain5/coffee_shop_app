import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffee_shop_app/src/features/pos/domain/order_models.dart';
import 'package:coffee_shop_app/src/features/pos/presentation/controllers/order_submission_controller.dart';
import 'package:coffee_shop_app/src/utils/async_value_ui.dart';
import 'package:coffee_shop_app/src/utils/currency_utils.dart';

/// Shown immediately after an order is created (still unpaid). Forces the
/// cashier to record cash/card payment before the sale is considered done —
/// there's no "skip" here since there's currently no other screen in the app
/// to resume payment on an order left unpaid.
class PaymentDialog extends ConsumerWidget {
  const PaymentDialog({super.key, required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(orderSubmissionControllerProvider, (_, next) {
      next.showAlertDialogOnError(context);
    });

    final submission = ref.watch(orderSubmissionControllerProvider);
    final currentOrder = submission.valueOrNull;
    final isPaid = currentOrder?.status == 'paid';
    final isLoading = submission.isLoading;

    if (isPaid) {
      return AlertDialog(
        title: const Text('Order complete'),
        content: Text(
          'Total ${formatCents(currentOrder!.total)} recorded as paid.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              ref.read(orderSubmissionControllerProvider.notifier).reset();
              Navigator.of(context).pop();
            },
            child: const Text('New Order'),
          ),
        ],
      );
    }

    return AlertDialog(
      title: const Text('Take Payment'),
      content: Text('Total due: ${formatCents(order.total)}'),
      actions: [
        TextButton(
          onPressed: isLoading
              ? null
              : () => ref
                  .read(orderSubmissionControllerProvider.notifier)
                  .recordPayment(
                    orderId: order.id,
                    paymentSource: 'cash',
                    amount: order.total,
                  ),
          child: const Text('Cash'),
        ),
        TextButton(
          onPressed: isLoading
              ? null
              : () => ref
                  .read(orderSubmissionControllerProvider.notifier)
                  .recordPayment(
                    orderId: order.id,
                    paymentSource: 'card_external',
                    amount: order.total,
                  ),
          child: const Text('Card'),
        ),
      ],
    );
  }
}
