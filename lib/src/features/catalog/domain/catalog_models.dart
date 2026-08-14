import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_models.freezed.dart';

@freezed
class CategoryModel with _$CategoryModel {
  const factory CategoryModel({
    required String id,
    required String name,
    required int sortOrder,
    required bool isActive,
  }) = _CategoryModel;
}

@freezed
class ModifierOptionModel with _$ModifierOptionModel {
  const factory ModifierOptionModel({
    required String id,
    required String name,
    required int priceDelta,
    required int sortOrder,
    required bool isActive,
  }) = _ModifierOptionModel;
}

@freezed
class ModifierGroupModel with _$ModifierGroupModel {
  const factory ModifierGroupModel({
    required String id,
    required String name,
    required int minSelect,
    int? maxSelect,
    required bool allowQuantity,
    required int sortOrder,
    required List<ModifierOptionModel> options,
  }) = _ModifierGroupModel;
}

@freezed
class ProductModel with _$ProductModel {
  const factory ProductModel({
    required String id,
    String? categoryId,
    required String name,
    String? description,
    required int basePrice,
    required bool isActive,
    @Default([]) List<ModifierGroupModel> modifierGroups,
  }) = _ProductModel;
}
