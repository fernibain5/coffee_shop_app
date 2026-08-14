import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffee_shop_app/src/common_widgets/async_value_widget.dart';
import 'package:coffee_shop_app/src/common_widgets/primary_button.dart';
import 'package:coffee_shop_app/src/constants/app_colors.dart';
import 'package:coffee_shop_app/src/constants/app_sizes.dart';
import 'package:coffee_shop_app/src/features/catalog/application/catalog_providers.dart';
import 'package:coffee_shop_app/src/features/catalog/domain/catalog_models.dart';
import 'package:coffee_shop_app/src/utils/currency_utils.dart';

class ModifierSelectionResult {
  const ModifierSelectionResult({
    required this.product,
    required this.quantity,
    required this.selectedOptionIds,
  });

  final ProductModel product;
  final int quantity;
  final List<String> selectedOptionIds;
}

/// Modal sheet for configuring a single product before it's added to the
/// cart: picks modifier options (respecting each group's minSelect/
/// maxSelect/allowQuantity) and a line quantity. Always fetches
/// `GET /products/:id` for the full modifier config, even for products with
/// no groups, so it's the single entry point regardless of product shape.
class ModifierSelectionSheet extends ConsumerStatefulWidget {
  const ModifierSelectionSheet({super.key, required this.productId});

  final String productId;

  @override
  ConsumerState<ModifierSelectionSheet> createState() =>
      _ModifierSelectionSheetState();
}

class _ModifierSelectionSheetState
    extends ConsumerState<ModifierSelectionSheet> {
  final Map<String, int> _selectionCounts = {};
  int _quantity = 1;

  bool _isGroupValid(ModifierGroupModel group) {
    final distinctSelected =
        group.options.where((o) => (_selectionCounts[o.id] ?? 0) > 0).length;
    if (distinctSelected < group.minSelect) return false;
    final maxSelect = group.maxSelect;
    if (maxSelect != null && distinctSelected > maxSelect) return false;
    return true;
  }

  int _computeUnitPrice(ProductModel product) {
    var price = product.basePrice;
    for (final group in product.modifierGroups) {
      for (final option in group.options) {
        price += option.priceDelta * (_selectionCounts[option.id] ?? 0);
      }
    }
    return price;
  }

  List<String> _flattenSelectedOptionIds() {
    final ids = <String>[];
    _selectionCounts.forEach((id, count) {
      for (var i = 0; i < count; i++) {
        ids.add(id);
      }
    });
    return ids;
  }

  @override
  Widget build(BuildContext context) {
    final detailAsync = ref.watch(productDetailProvider(widget.productId));

    return Padding(
      padding: EdgeInsets.only(
        left: Sizes.p16,
        right: Sizes.p16,
        top: Sizes.p16,
        bottom: MediaQuery.of(context).viewInsets.bottom + Sizes.p16,
      ),
      child: SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85,
          ),
          child: AsyncValueWidget<ProductModel>(
            value: detailAsync,
            errorWidget: const Padding(
              padding: EdgeInsets.all(Sizes.p16),
              child: Text('Could not load this product. Try again.'),
            ),
            data: (product) {
              final groupsValid = product.modifierGroups.every(_isGroupValid);
              final unitPrice = _computeUnitPrice(product);

              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    gapH16,
                    for (final group in product.modifierGroups) ...[
                      _ModifierGroupSection(
                        group: group,
                        selectionCounts: _selectionCounts,
                        onChanged: () => setState(() {}),
                      ),
                      gapH16,
                    ],
                    Row(
                      children: [
                        const Text('Quantity'),
                        const Spacer(),
                        IconButton(
                          onPressed: _quantity > 1
                              ? () => setState(() => _quantity--)
                              : null,
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text('$_quantity'),
                        IconButton(
                          onPressed: () => setState(() => _quantity++),
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                    gapH16,
                    PrimaryButton(
                      text:
                          'Add to Cart · ${formatCents(unitPrice * _quantity)}',
                      isSizedFullWidth: true,
                      foregroundColor: AppColor.coffeeEspresso,
                      onPressed: groupsValid
                          ? () => Navigator.of(context).pop(
                                ModifierSelectionResult(
                                  product: product,
                                  quantity: _quantity,
                                  selectedOptionIds:
                                      _flattenSelectedOptionIds(),
                                ),
                              )
                          : null,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ModifierGroupSection extends StatelessWidget {
  const _ModifierGroupSection({
    required this.group,
    required this.selectionCounts,
    required this.onChanged,
  });

  final ModifierGroupModel group;
  final Map<String, int> selectionCounts;
  final VoidCallback onChanged;

  int get _distinctSelected =>
      group.options.where((o) => (selectionCounts[o.id] ?? 0) > 0).length;

  String get _requirementLabel {
    final maxSelect = group.maxSelect;
    if (group.minSelect == 0 && maxSelect == null) return 'Optional';
    if (maxSelect == group.minSelect) return 'Choose ${group.minSelect}';
    if (maxSelect == null) return 'Choose at least ${group.minSelect}';
    return 'Choose ${group.minSelect}-$maxSelect';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${group.name} · $_requirementLabel',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        for (final option in group.options)
          if (group.allowQuantity)
            _QuantityOptionTile(
              option: option,
              count: selectionCounts[option.id] ?? 0,
              onChanged: (count) {
                selectionCounts[option.id] = count;
                onChanged();
              },
            )
          else
            CheckboxListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              value: (selectionCounts[option.id] ?? 0) > 0,
              title: Text(
                option.priceDelta == 0
                    ? option.name
                    : '${option.name} (+${formatCents(option.priceDelta)})',
              ),
              onChanged: (checked) {
                final maxSelect = group.maxSelect;
                final canEnable =
                    maxSelect == null || _distinctSelected < maxSelect;
                if (checked == true && !canEnable) return;
                selectionCounts[option.id] = (checked ?? false) ? 1 : 0;
                onChanged();
              },
            ),
      ],
    );
  }
}

class _QuantityOptionTile extends StatelessWidget {
  const _QuantityOptionTile({
    required this.option,
    required this.count,
    required this.onChanged,
  });

  final ModifierOptionModel option;
  final int count;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Sizes.p4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              option.priceDelta == 0
                  ? option.name
                  : '${option.name} (+${formatCents(option.priceDelta)} ea)',
            ),
          ),
          IconButton(
            onPressed: count > 0 ? () => onChanged(count - 1) : null,
            icon: const Icon(Icons.remove_circle_outline),
          ),
          Text('$count'),
          IconButton(
            onPressed: () => onChanged(count + 1),
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
    );
  }
}
