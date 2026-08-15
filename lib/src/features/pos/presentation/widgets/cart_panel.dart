import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffee_shop_app/src/common_widgets/primary_button.dart';
import 'package:coffee_shop_app/src/constants/app_colors.dart';
import 'package:coffee_shop_app/src/constants/app_sizes.dart';
import 'package:coffee_shop_app/src/features/pos/application/cart_controller.dart';
import 'package:coffee_shop_app/src/features/pos/domain/cart_line_item.dart';
import 'package:coffee_shop_app/src/features/pos/presentation/controllers/order_submission_controller.dart';
import 'package:coffee_shop_app/src/features/pos/presentation/widgets/payment_dialog.dart';
import 'package:coffee_shop_app/src/utils/async_value_ui.dart';
import 'package:coffee_shop_app/src/utils/currency_utils.dart';

class CartPanel extends ConsumerWidget {
  const CartPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(orderSubmissionControllerProvider, (previous, next) {
      next.showAlertDialogOnError(context);
      final order = next.valueOrNull;
      final wasDifferentOrder = previous?.valueOrNull?.id != order?.id;
      if (order != null && order.paymentSource == null && wasDifferentOrder) {
        showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (_) => PaymentDialog(order: order),
        );
      }
    });

    final cart = ref.watch(cartControllerProvider);
    final submission = ref.watch(orderSubmissionControllerProvider);
    final total = cart.fold<int>(0, (sum, item) => sum + item.lineTotal);

    return Container(
      width: 360,
      color: Theme.of(context).colorScheme.surface,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(Sizes.p16),
            child: Align(
              alignment: Alignment.centerLeft,
              child:
                  Text('Cart', style: Theme.of(context).textTheme.titleLarge),
            ),
          ),
          Expanded(
            child: cart.isEmpty
                ? const Center(child: Text('Cart is empty'))
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
                    itemCount: cart.length,
                    separatorBuilder: (_, __) => const Divider(),
                    itemBuilder: (context, index) =>
                        _CartLineTile(item: cart[index]),
                  ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(Sizes.p16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total'),
                    Text(formatCents(total),
                        style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
                gapH12,
                PrimaryButton(
                  text: 'Place Order',
                  isSizedFullWidth: true,
                  isLoading: submission.isLoading,
                  backgroundColor: AppColor.coffeeOrange,
                  foregroundColor: AppColor.coffeeEspresso,
                  onPressed: cart.isEmpty || submission.isLoading
                      ? null
                      : () => ref
                          .read(orderSubmissionControllerProvider.notifier)
                          .submitOrder(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CartLineTile extends ConsumerWidget {
  const _CartLineTile({required this.item});

  final CartLineItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Sizes.p8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${item.quantity}x ${item.product.name}'),
                if (item.selectedOptions.isNotEmpty)
                  Text(
                    item.selectedOptions.map((o) => o.name).join(', '),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                Text(
                  formatCents(item.lineTotal),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => ref
                .read(cartControllerProvider.notifier)
                .removeItem(item.lineId),
          ),
        ],
      ),
    );
  }
}
