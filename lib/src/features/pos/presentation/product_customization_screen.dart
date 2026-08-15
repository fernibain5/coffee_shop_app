import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:coffee_shop_app/src/common_widgets/async_value_widget.dart';
import 'package:coffee_shop_app/src/common_widgets/primary_button.dart';
import 'package:coffee_shop_app/src/constants/app_colors.dart';
import 'package:coffee_shop_app/src/constants/app_sizes.dart';
import 'package:coffee_shop_app/src/features/pos/domain/modifier_selection_result.dart';
import 'package:coffee_shop_app/src/features/pos/presentation/controllers/product_customization_controller.dart';
import 'package:coffee_shop_app/src/features/pos/presentation/widgets/product_header_image.dart';
import 'package:coffee_shop_app/src/features/pos/presentation/widgets/product_step_card.dart';
import 'package:coffee_shop_app/src/utils/currency_utils.dart';

/// Full-screen replacement for the old modifier-selection bottom sheet:
/// a header photo, then one expandable "step" per modifier group revealed
/// progressively as the staff member completes each one, then a persistent
/// bottom bar for quantity + Add to Cart. Pushed on the root navigator (see
/// `app_router.dart`), so it covers the staff `NavigationRail` entirely.
class ProductCustomizationScreen extends ConsumerWidget {
  const ProductCustomizationScreen({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller =
        ref.read(productCustomizationControllerProvider(productId).notifier);
    final wizardAsync =
        ref.watch(productCustomizationControllerProvider(productId));

    return Scaffold(
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const ProductHeaderImage(),
              Expanded(
                child: SingleChildScrollView(
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: Padding(
                        padding: const EdgeInsets.all(Sizes.p16),
                        child: AsyncValueWidget<ProductCustomizationState>(
                          value: wizardAsync,
                          errorWidget: const Padding(
                            padding: EdgeInsets.symmetric(vertical: Sizes.p32),
                            child: Text(
                              'Could not load this product. Try again.',
                            ),
                          ),
                          data: (wizardState) {
                            final product = wizardState.product;
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name,
                                  style:
                                      Theme.of(context).textTheme.headlineSmall,
                                ),
                                if ((product.description ?? '').isNotEmpty) ...[
                                  gapH8,
                                  Text(
                                    product.description!,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(color: AppColor.grey),
                                  ),
                                ],
                                gapH24,
                                _StepsSection(
                                  state: wizardState,
                                  controller: controller,
                                ),
                                gapH24,
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(Sizes.p12),
                child: _CloseButton(onTap: () => context.pop()),
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar: _BottomBar(
      //   wizardState: wizardAsync.valueOrNull,
      //   onDecrement: () => controller
      //       .setQuantity((wizardAsync.valueOrNull?.quantity ?? 1) - 1),
      //   onIncrement: () => controller
      //       .setQuantity((wizardAsync.valueOrNull?.quantity ?? 1) + 1),
      //   onAddToCart: () {
      //     final wizardState = wizardAsync.valueOrNull;
      //     if (wizardState == null ||
      //         !areAllGroupsValid(
      //             wizardState.product, wizardState.selectionCounts)) {
      //       return;
      //     }
      //     context.pop(
      //       ModifierSelectionResult(
      //         product: wizardState.product,
      //         quantity: wizardState.quantity,
      //         selectedOptionIds:
      //             flattenSelectedOptionIds(wizardState.selectionCounts),
      //       ),
      //     );
      //   },
      // ),
    );
  }
}

class _StepsSection extends StatelessWidget {
  const _StepsSection({
    required this.state,
    required this.controller,
  });

  final ProductCustomizationState state;
  final ProductCustomizationController controller;

  @override
  Widget build(BuildContext context) {
    final sortedGroups = state.sortedGroups;
    if (sortedGroups.isEmpty) return const SizedBox.shrink();

    final visibleGroups = sortedGroups.take(state.revealedCount);

    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      alignment: Alignment.topCenter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final group in visibleGroups)
            TweenAnimationBuilder<double>(
              key: ValueKey(group.id),
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 250),
              builder: (context, t, child) => Opacity(
                opacity: t,
                child: Transform.translate(
                  offset: Offset(0, (1 - t) * 16),
                  child: child,
                ),
              ),
              child: ProductStepCard(
                group: group,
                stepNumber: sortedGroups.indexOf(group) + 1,
                selectionCounts: state.selectionCounts,
                isExpanded: state.expandedGroupId == group.id,
                isValid: isGroupValid(group, state.selectionCounts),
                onHeaderTap: () => controller.toggleExpanded(group.id),
                onOptionCountChanged: (optionId, count) =>
                    controller.setOptionCount(group, optionId, count),
                onContinue: () => controller.continueFromGroup(group),
              ),
            ),
        ],
      ),
    );
  }
}

class _CloseButton extends StatelessWidget {
  const _CloseButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.35),
      shape: const CircleBorder(),
      child: IconButton(
        icon: const Icon(Icons.close, color: Colors.white),
        onPressed: onTap,
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.wizardState,
    required this.onDecrement,
    required this.onIncrement,
    required this.onAddToCart,
  });

  final ProductCustomizationState? wizardState;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    final state = wizardState;
    final quantity = state?.quantity ?? 1;
    final canAddToCart = state != null &&
        areAllGroupsValid(state.product, state.selectionCounts);
    final unitPrice = state == null
        ? 0
        : unitPriceCents(state.product, state.selectionCounts);

    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(Sizes.p16),
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Row(
              children: [
                IconButton(
                  onPressed: quantity > 1 ? onDecrement : null,
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                Text(
                  '$quantity',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                IconButton(
                  onPressed: onIncrement,
                  icon: const Icon(Icons.add_circle_outline),
                ),
                gapW16,
                Expanded(
                  child: PrimaryButton(
                    text: state != null
                        ? 'Add to Cart · ${formatCents(unitPrice * quantity)}'
                        : 'Add to Cart',
                    backgroundColor: AppColor.coffeeOrange,
                    foregroundColor: AppColor.coffeeEspresso,
                    isSizedFullWidth: true,
                    onPressed: canAddToCart ? onAddToCart : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
