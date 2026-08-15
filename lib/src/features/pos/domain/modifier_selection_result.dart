import 'package:coffee_shop_app/src/features/catalog/domain/catalog_models.dart';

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
