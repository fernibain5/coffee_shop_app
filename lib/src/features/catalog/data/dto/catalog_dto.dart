import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:coffee_shop_app/src/features/catalog/domain/catalog_models.dart';

part 'catalog_dto.freezed.dart';
part 'catalog_dto.g.dart';

@freezed
class CategoryDto with _$CategoryDto {
  const CategoryDto._();

  const factory CategoryDto({
    required String id,
    required String name,
    required int sortOrder,
    required bool isActive,
  }) = _CategoryDto;

  factory CategoryDto.fromJson(Map<String, dynamic> json) =>
      _$CategoryDtoFromJson(json);

  CategoryModel toDomain() => CategoryModel(
        id: id,
        name: name,
        sortOrder: sortOrder,
        isActive: isActive,
      );
}

@freezed
class ModifierOptionDto with _$ModifierOptionDto {
  const ModifierOptionDto._();

  const factory ModifierOptionDto({
    required String id,
    required String name,
    required int priceDelta,
    required int sortOrder,
    required bool isActive,
  }) = _ModifierOptionDto;

  factory ModifierOptionDto.fromJson(Map<String, dynamic> json) =>
      _$ModifierOptionDtoFromJson(json);

  ModifierOptionModel toDomain() => ModifierOptionModel(
        id: id,
        name: name,
        priceDelta: priceDelta,
        sortOrder: sortOrder,
        isActive: isActive,
      );
}

/// Shape returned inside `GET /products/:id`'s `modifierGroups` array: the
/// full `ModifierGroup` flattened together with the product-group join's
/// `sortOrder` (see `ProductsService.findOne` on the backend).
@freezed
class ModifierGroupDto with _$ModifierGroupDto {
  const ModifierGroupDto._();

  const factory ModifierGroupDto({
    required String id,
    required String name,
    required int minSelect,
    int? maxSelect,
    required bool allowQuantity,
    required int sortOrder,
    required List<ModifierOptionDto> options,
  }) = _ModifierGroupDto;

  factory ModifierGroupDto.fromJson(Map<String, dynamic> json) =>
      _$ModifierGroupDtoFromJson(json);

  ModifierGroupModel toDomain() => ModifierGroupModel(
        id: id,
        name: name,
        minSelect: minSelect,
        maxSelect: maxSelect,
        allowQuantity: allowQuantity,
        sortOrder: sortOrder,
        options: options.map((o) => o.toDomain()).toList(),
      );
}

/// Shape returned by `GET /products` (list) — no modifier groups included.
@freezed
class ProductDto with _$ProductDto {
  const ProductDto._();

  const factory ProductDto({
    required String id,
    String? categoryId,
    required String name,
    String? description,
    required int basePrice,
    required bool isActive,
  }) = _ProductDto;

  factory ProductDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDtoFromJson(json);

  ProductModel toDomain() => ProductModel(
        id: id,
        categoryId: categoryId,
        name: name,
        description: description,
        basePrice: basePrice,
        isActive: isActive,
      );
}

/// Shape returned by `GET /products/:id` — includes flattened modifier
/// groups (each with its nested, sorted options).
@freezed
class ProductDetailDto with _$ProductDetailDto {
  const ProductDetailDto._();

  const factory ProductDetailDto({
    required String id,
    String? categoryId,
    required String name,
    String? description,
    required int basePrice,
    required bool isActive,
    required List<ModifierGroupDto> modifierGroups,
  }) = _ProductDetailDto;

  factory ProductDetailDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailDtoFromJson(json);

  ProductModel toDomain() => ProductModel(
        id: id,
        categoryId: categoryId,
        name: name,
        description: description,
        basePrice: basePrice,
        isActive: isActive,
        modifierGroups: modifierGroups.map((g) => g.toDomain()).toList(),
      );
}
