import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:coffee_shop_app/src/features/catalog/domain/catalog_models.dart';
import 'package:coffee_shop_app/src/features/pos/domain/cart_line_item.dart';

part 'cart_controller.g.dart';

@riverpod
class CartController extends _$CartController {
  int _nextLineId = 0;

  @override
  List<CartLineItem> build() => [];

  void addItem({
    required ProductModel product,
    required int quantity,
    List<String> selectedOptionIds = const [],
  }) {
    state = [
      ...state,
      CartLineItem(
        lineId: 'line_${_nextLineId++}',
        product: product,
        quantity: quantity,
        selectedOptionIds: selectedOptionIds,
      ),
    ];
  }

  void removeItem(String lineId) {
    state = state.where((item) => item.lineId != lineId).toList();
  }

  void updateQuantity(String lineId, int quantity) {
    if (quantity < 1) return;
    state = [
      for (final item in state)
        if (item.lineId == lineId) item.copyWith(quantity: quantity) else item,
    ];
  }

  void clear() => state = [];
}
