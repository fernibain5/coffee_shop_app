import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:coffee_shop_app/src/constants/app_sizes.dart';
import 'package:coffee_shop_app/src/features/catalog/domain/catalog_models.dart';
import 'package:coffee_shop_app/src/features/pos/application/cart_controller.dart';
import 'package:coffee_shop_app/src/features/pos/domain/modifier_selection_result.dart';
import 'package:coffee_shop_app/src/routing/app_router.dart';
import 'package:coffee_shop_app/src/utils/currency_utils.dart';

class ProductGridItem extends ConsumerWidget {
  const ProductGridItem({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () async {
          final result = await context.pushNamed<ModifierSelectionResult>(
            AppRoute.productCustomization.name,
            pathParameters: {'productId': product.id},
          );
          if (result != null) {
            ref.read(cartControllerProvider.notifier).addItem(
                  product: result.product,
                  quantity: result.quantity,
                  selectedOptionIds: result.selectedOptionIds,
                );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(Sizes.p12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                product.name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              gapH8,
              Text(
                formatCents(product.basePrice),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
