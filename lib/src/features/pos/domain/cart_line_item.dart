import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:coffee_shop_app/src/features/catalog/domain/catalog_models.dart';

part 'cart_line_item.freezed.dart';

@freezed
class CartLineItem with _$CartLineItem {
  const CartLineItem._();

  const factory CartLineItem({
    required String lineId,
    required ProductModel product,
    required int quantity,
    @Default([]) List<String> selectedOptionIds,
  }) = _CartLineItem;

  /// Resolves [selectedOptionIds] against the product's modifier groups.
  /// Repeated ids (for `allowQuantity` options) appear once per repeat.
  List<ModifierOptionModel> get selectedOptions {
    final byId = {
      for (final group in product.modifierGroups)
        for (final option in group.options) option.id: option,
    };
    return selectedOptionIds
        .map((id) => byId[id])
        .whereType<ModifierOptionModel>()
        .toList();
  }

  /// Mirrors the backend's pricing formula exactly (see
  /// `OrdersService.createForStaff` on the API): base price plus the sum of
  /// every selected option's price delta, including repeats.
  int get unitPrice =>
      product.basePrice +
      selectedOptions.fold<int>(0, (sum, o) => sum + o.priceDelta);

  int get lineTotal => unitPrice * quantity;
}
